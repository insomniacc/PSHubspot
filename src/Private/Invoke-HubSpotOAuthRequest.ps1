function Invoke-HubSpotOAuthRequest {
    <#
        Posts a form to a HubSpot OAuth endpoint (token, token/introspect, token/revoke) and returns the parsed response.
        These endpoints take the app's credentials in the body and no access token, so this works without Set-HubSpotAuth.
        A failure writes a non-terminating error with HubSpot's message.
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The path under oauth/2026-09/, e.g token/introspect
        $Path,
        [Parameter(Mandatory)]
        [hashtable]
        #The form fields
        $Body
    )

    $Auth = $Script:HubSpotAuth
    $WebParameters = if($Auth){ $Auth.WebParameters }else{ @{} }
    $BaseUrl = if($Auth.BaseUrl){ $Auth.BaseUrl }else{ 'https://api.hubapi.com' }
    try{
        Invoke-RestMethod -Method Post -Uri "$BaseUrl/oauth/2026-09/$Path" -Body $Body -ContentType 'application/x-www-form-urlencoded' -UseBasicParsing -Verbose:$false @WebParameters -ErrorAction Stop
    }catch{
        $Detail = try{ ($_.ErrorDetails.Message | ConvertFrom-Json).message }catch{ $null }
        Write-Error -Message "HubSpot: $(if($Detail){ $Detail }else{ $_.Exception.Message }) [POST oauth/2026-09/$Path]" -Category InvalidOperation -ErrorId 'HubSpotOAuthRequestFailed'
    }
}
