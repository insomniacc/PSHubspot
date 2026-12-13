function Invoke-HubSpotRestMethod {
    <#
    .SYNOPSIS
        Calls a HubSpot JSON API, with query string building and pagination
    .DESCRIPTION
        Builds the query string from -Query, sends -Body as JSON and returns the parsed response.
        With -Paginate the items in the response's 'results' are returned, following 'paging.next.after' until there are no more pages (or -Limit items were returned).
        GET calls pass 'after' in the query string, other methods in the body (e.g search), so they need -Body as a hashtable.
        Batch APIs return failed inputs in the 'errors' of a successful (207) response, each is written as a non-terminating error.
        Uses Invoke-HubSpotWebRequest, so authentication, rate limiting and retries are handled the same way.
    .EXAMPLE
        Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/contacts" -Query @{ limit = 100; properties = 'email','firstname' } -Paginate
        Returns every contact with the email and firstname properties
    .EXAMPLE
        Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/contacts/search" -Method Post -Body @{ query = 'maria'; limit = 10 } -Paginate -Limit 25
        Returns the first 25 contacts matching a search
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/overview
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
        [System.Collections.IDictionary]
        #Query string parameters. Arrays are sent as repeated parameters, empty values are skipped.
        $Query,
        [object]
        #The request body, sent as JSON (strings are sent as they are)
        $Body,
        [string]
        #The body's content type, JSON by default
        $ContentType = 'application/json; charset=utf-8',
        [System.Collections.IDictionary]
        #A multipart/form-data body instead of -Body: FileInfo values (e.g from Get-Item) are sent as files, other values as text (non-strings as JSON)
        $Form,
        [switch]
        #Returns the items from each page of results instead of the response
        $Paginate,
        [ValidateRange(0, [int]::MaxValue)]
        [int]
        #With -Paginate, the maximum number of items to return. 0 returns all.
        $Limit = 0,
        [switch]
        #Authenticates with the developer API key (hapikey) instead of the access token
        $UseDeveloperApiKey
    )

    #? HubSpot answers a POST without a JSON body with 415 Unsupported Media Type
    if($Method -eq 'Post' -and $null -eq $Body -and -not $Form){ $Body = @{} }
    #? The 'after' cursor of a non GET call goes into the body, which only works for a dictionary (otherwise the first page is requested forever)
    if($Paginate -and $Method -ne 'Get' -and $Body -isnot [System.Collections.IDictionary]){ throw "-Paginate with -Method $Method needs -Body as a hashtable" }
    #? Copies, so the 'after' cursor is not written to the caller's objects
    $QueryCopy = [ordered]@{}
    if($Query){ foreach($Key in $Query.Keys){ $QueryCopy[$Key] = $Query[$Key] } }
    if($Body -is [System.Collections.IDictionary]){
        $BodyCopy = [ordered]@{}
        foreach($Key in $Body.Keys){ $BodyCopy[$Key] = $Body[$Key] }
        $Body = $BodyCopy
    }

    $Count = 0
    do{
        $QueryString = @(foreach($Key in $QueryCopy.Keys){
            foreach($Value in @($QueryCopy[$Key])){
                if("$Value" -ne ''){
                    $Value = if($Value -is [bool]){ "$Value".ToLower() }else{ "$Value" }
                    "$([uri]::EscapeDataString($Key))=$([uri]::EscapeDataString($Value))"
                }
            }
        }) -join '&'

        $Request = @{
            Uri                = if($QueryString){ "$Uri$(if($Uri.Contains('?')){ '&' }else{ '?' })$QueryString" }else{ $Uri }
            Method             = $Method
            UseRestMethod      = $true
            UseDeveloperApiKey = $UseDeveloperApiKey
        }
        if($null -ne $Body){
            $Request.Body = if($Body -is [string]){ $Body }else{ ConvertTo-Json -InputObject $Body -Depth 20 -Compress }
            #? The charset stops Windows PowerShell 5.1 sending the body as ISO-8859-1
            $Request.ContentType = $ContentType
        }
        if($Form){
            #? Built by hand, as Invoke-WebRequest -Form is PowerShell 7 only
            # shortcut: the whole body is built in memory, so a form over 2 GB fails; write it to a temp file and send it with -InFile if that is ever needed
            $Boundary = [guid]::NewGuid().ToString('N')
            $Stream = [System.IO.MemoryStream]::new()
            $Write = { param($Text) $Bytes = [System.Text.Encoding]::UTF8.GetBytes($Text); $Stream.Write($Bytes, 0, $Bytes.Length) }
            foreach($Key in $Form.Keys){
                foreach($Value in @($Form[$Key])){
                    if($Value -is [System.IO.FileInfo]){
                        & $Write "--$Boundary`r`nContent-Disposition: form-data; name=`"$Key`"; filename=`"$($Value.Name)`"`r`nContent-Type: application/octet-stream`r`n`r`n"
                        $File = [System.IO.File]::OpenRead($Value.FullName)
                        try{ $File.CopyTo($Stream) }finally{ $File.Dispose() }
                    }else{
                        & $Write "--$Boundary`r`nContent-Disposition: form-data; name=`"$Key`"`r`n`r`n$(if($Value -is [string]){ $Value }else{ ConvertTo-Json -InputObject $Value -Depth 20 -Compress })"
                    }
                    & $Write "`r`n"
                }
            }
            & $Write "--$Boundary--`r`n"
            $Request.Body = $Stream.ToArray()
            $Request.ContentType = "multipart/form-data; boundary=$Boundary"
        }

        $Response = Invoke-HubSpotWebRequest @Request
        if($Response -and $Response.PSObject.Properties['numErrors']){
            foreach($BatchError in $Response.errors){
                #? A record without associations is an empty result rather than a failure
                if($BatchError.subCategory -eq 'crm.associations.NO_ASSOCIATIONS_FOUND'){ continue }
                Write-Error -Message "HubSpot: $($BatchError.message) ($($BatchError.category)) [$($Method.ToUpper()) $Uri]" -Category InvalidResult -ErrorId 'HubSpotBatchItemFailed' -TargetObject $BatchError.context
            }
        }
        if(-not $Paginate){
            #? Windows PowerShell 5.1 returns an empty string for an empty (204) response
            if($Response -isnot [string] -or $Response){ $Response }
            return
        }

        foreach($Item in $Response.results){
            $Item
            $Count++
            if($Limit -and $Count -ge $Limit){ return }
        }

        $Previous = if($Method -eq 'Get'){ $QueryCopy['after'] }else{ $Body['after'] }
        $After = $Response.paging.next.after
        #? Some APIs (e.g. the security activity log) return the same cursor again on their last page
        if($After -eq $Previous){ break }
        if($Method -eq 'Get'){ $QueryCopy.after = $After }else{ $Body.after = $After }
    }while($After)
}
