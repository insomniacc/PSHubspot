function Invoke-HubSpotWebRequest {
    <#
    .SYNOPSIS
        Makes an authenticated call to the HubSpot API
    .DESCRIPTION
        A wrapper for Invoke-WebRequest / Invoke-RestMethod that adds the authentication set with Set-HubSpotAuth.
        Relative URIs are resolved against https://api.hubapi.com.
        Rate limited calls (429) are retried once the limit resets, except the daily limit. Transient failures (503, and 502, 504 and connection failures for non POST calls) are retried with a backoff. See -MaxRetries on Set-HubSpotAuth.
        A failed call writes a non-terminating error including HubSpot's error message and returns nothing, use -ErrorAction Stop to throw instead.
        Most commands use Invoke-HubSpotRestMethod, which also handles JSON and pagination.
    .EXAMPLE
        Invoke-HubSpotWebRequest -Uri "crm/objects/2026-09/contacts?limit=1"
        Returns the raw response, including headers
    .EXAMPLE
        Invoke-HubSpotWebRequest -Uri "crm/objects/2026-09/contacts" -Method Post -Body '{"properties":{"email":"a@b.com"}}' -ContentType "application/json" -UseRestMethod
    .LINK
        https://developers.hubspot.com/docs/developer-tooling/platform/usage-guidelines
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #An absolute URI or one relative to https://api.hubapi.com, e.g crm/objects/2026-09/contacts
        $Uri,
        [ValidateSet('Get', 'Post', 'Put', 'Patch', 'Delete')]
        [string]
        #The HTTP method
        $Method = 'Get',
        [hashtable]
        #Additional request headers, authentication is added automatically
        $Headers,
        [object]
        #The request body
        $Body,
        [string]
        #The content type of the request body
        $ContentType,
        [string]
        #Sends the content of this file as the request body
        $InFile,
        [string]
        #Saves the response body to this file
        $OutFile,
        [switch]
        #Returns the parsed response (Invoke-RestMethod) instead of the raw response (Invoke-WebRequest)
        $UseRestMethod,
        [switch]
        #Authenticates with the developer API key (hapikey) instead of the access token, used by app management APIs
        $UseDeveloperApiKey,
        [ValidateRange(0, 10)]
        [int]
        #Overrides the retry count set with Set-HubSpotAuth for this call
        $MaxRetries = -1
    )

    Assert-HubSpotAuth -UseDeveloperApiKey:$UseDeveloperApiKey
    $Auth = $Script:HubSpotAuth
    if($MaxRetries -lt 0){ $MaxRetries = $Auth.MaxRetries }
    if($Uri -notmatch '^https?://'){ $Uri = "$($Auth.BaseUrl)/$($Uri.TrimStart('/'))" }

    $CallUri = $Uri
    $AllHeaders = @{}
    if($UseDeveloperApiKey){
        #? Kept out of $Uri, so the key is never written to verbose output or errors
        $CallUri += "$(if($Uri.Contains('?')){ '&' }else{ '?' })hapikey=$([uri]::EscapeDataString([System.Net.NetworkCredential]::new('', $Auth.DeveloperApiKey).Password))"
    }else{
        $AllHeaders.Authorization = "Bearer $([System.Net.NetworkCredential]::new('', $Auth.AccessToken).Password)"
    }
    if($Headers){ $AllHeaders += $Headers }

    $Parameters = @{ Uri = $CallUri; Method = $Method; Headers = $AllHeaders; UseBasicParsing = $true; ErrorAction = 'Stop'; Verbose = $false } + $Auth.WebParameters
    foreach($Name in 'Body', 'ContentType', 'InFile', 'OutFile'){
        if($PSBoundParameters.ContainsKey($Name)){ $Parameters[$Name] = $PSBoundParameters[$Name] }
    }
    #? Runs in a nested pipeline: an exception caught in a function still lands in every caller's -ErrorVariable, even when it is handled (retries)
    #? Defined here so it is bound to the module, keeping mocks of Invoke-RestMethod / Invoke-WebRequest in module scope working
    $Call = {
        param($Parameters, $UseRestMethod)
        $ProgressPreference = 'SilentlyContinue'
        try{
            $Response = if($UseRestMethod){ Invoke-RestMethod @Parameters }else{ Invoke-WebRequest @Parameters }
            [PSCustomObject]@{ Response = $Response }
        }catch{
            $Content = $_.ErrorDetails.Message
            #? Windows PowerShell 5.1 can leave ErrorDetails empty, the body is then read from the response stream
            if(-not $Content -and $_.Exception.Response -and $_.Exception.Response.PSObject.Methods['GetResponseStream']){
                $Content = try{ [System.IO.StreamReader]::new($_.Exception.Response.GetResponseStream()).ReadToEnd() }catch{ $null }
            }
            [PSCustomObject]@{ ErrorRecord = $_; Content = $Content }
        }
    }

    $Attempt = 0
    while($true){
        Write-Verbose "$($Method.ToUpper()) $Uri"
        $PowerShell = [powershell]::Create([System.Management.Automation.RunspaceMode]::CurrentRunspace)
        try{
            $Result = $PowerShell.AddScript('param($Call, $Parameters, $UseRestMethod) & $Call $Parameters $UseRestMethod').AddArgument($Call).AddArgument($Parameters).AddArgument($UseRestMethod.IsPresent).Invoke()[0]
        }finally{
            $PowerShell.Dispose()
        }
        if(-not $Result.ErrorRecord){
            if($null -ne $Result.Response){ $Result.Response }
            return
        }
        $ErrorRecord = $Result.ErrorRecord
        $Response = $ErrorRecord.Exception.Response
        $StatusCode = [int]$Response.StatusCode
        $Content = $Result.Content
        #? Some errors (e.g a 404 for an unknown record) return HTML rather than JSON
        $HubSpotError = if($Content -match '^\s*\{'){ $Content | ConvertFrom-Json }

        $Wait = 0
        if($StatusCode -eq 429 -and $HubSpotError.policyName -ne 'DAILY'){
            #? 429 has no Retry-After header, the window comes from the rate limit headers (10 seconds for the TEN_SECONDLY_ROLLING policy)
            $IntervalMs = try{ [int](@($Response.Headers.GetValues('X-HubSpot-RateLimit-Interval-Milliseconds'))[0]) }catch{ 0 }
            $Wait = if($HubSpotError.policyName -eq 'SECONDLY' -or $IntervalMs -le 0){ 1 }else{ [Math]::Ceiling($IntervalMs / 1000) }
        }elseif($StatusCode -eq 503 -or (
            #? Gateway errors and connection failures are not retried for POST, the request may already have been processed (e.g a record created)
            $Method -ne 'Post' -and ($StatusCode -in 502, 504 -or (
                $StatusCode -eq 0 -and
                $ErrorRecord.Exception.GetType().Name -in 'WebException', 'HttpRequestException', 'TimeoutException', 'TaskCanceledException'
            ))
        )){
            $Wait = [Math]::Pow(2, $Attempt + 1)
        }

        if($Wait -and $Attempt -lt $MaxRetries){
            $Attempt++
            Write-Warning "$(if($StatusCode -eq 429){ "Rate limit reached ($($HubSpotError.policyName))" }else{ $ErrorRecord.Exception.Message }). Retrying in $Wait seconds (attempt $Attempt of $MaxRetries)."
            Start-Sleep -Seconds $Wait
            continue
        }

        $Message = if($HubSpotError.message){
            "HubSpot: $(@($HubSpotError.message; foreach($E in $HubSpotError.errors){ "$(if($E.message){ $E.message }else{ $E.errorType })$(if($E.context.requiredGranularScopes){ " $(($E.context.requiredGranularScopes | Select-Object -Unique) -join ', ')" })" }) | Select-Object -Unique)$(if($HubSpotError.category){ " ($($HubSpotError.category))" })$(if($HubSpotError.correlationId){ " CorrelationId: $($HubSpotError.correlationId)" })"
        }else{
            $ErrorRecord.Exception.Message
        }
        #? HubSpot quotes the developer API key in some errors, e.g "This hapikey (<key>) does not have proper permissions!"
        $Message = $Message -replace '(?i)(hapikey\W{1,2})[\w-]{8,}', '$1***'
        #? A new exception, so try/catch with -ErrorAction Stop sees HubSpot's message rather than only the status code
        Write-Error -Exception ([System.Exception]::new("$Message [$($Method.ToUpper()) $Uri]", $ErrorRecord.Exception)) -Category InvalidOperation -ErrorId 'HubSpotWebRequestFailed' -TargetObject $Uri
        return
    }
}
