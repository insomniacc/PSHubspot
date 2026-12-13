function Assert-HubSpotAuth {
    <#
        Throws when no authentication is set, and requests a new OAuth access token when the current one is missing or about to expire.
    #>
    #? HubSpot returns tokens as plain text, they are only converted so they are kept as SecureStrings like the rest of the authentication
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSAvoidUsingConvertToSecureStringWithPlainText', '')]
    [CmdletBinding()]
    param (
        [switch]
        #The call authenticates with the developer API key instead of an access token
        $UseDeveloperApiKey
    )

    $Auth = $Script:HubSpotAuth
    if(-not $Auth){
        Throw "Please set HubSpot authentication with Set-HubSpotAuth"
    }
    if($UseDeveloperApiKey){
        if(-not $Auth.DeveloperApiKey){ Throw "This command needs a developer API key, set one with Set-HubSpotAuth -DeveloperApiKey" }
        return
    }
    if($Auth.Type -eq 'DeveloperApiKey'){
        Throw "This command needs an access token or OAuth app, set one with Set-HubSpotAuth"
    }
    #? Renewed a minute before it expires
    if($Auth.Type -ne 'OAuth' -or ($Auth.Expires -and $Auth.Expires.AddSeconds(-60) -gt (Get-Date))){
        return
    }

    $Body = @{
        client_id     = $Auth.ClientId
        client_secret = [System.Net.NetworkCredential]::new('', $Auth.ClientSecret).Password
    }
    if($Auth.RefreshToken){
        $Body.grant_type = 'refresh_token'
        $Body.refresh_token = [System.Net.NetworkCredential]::new('', $Auth.RefreshToken).Password
    }else{
        $Body.grant_type = 'client_credentials'
        if($Auth.Scope){ $Body.scope = $Auth.Scope -join ' ' }
    }

    try{
        $Token = Invoke-HubSpotOAuthRequest -Path token -Body $Body -ErrorAction Stop
    }catch{
        Throw "Unable to obtain a HubSpot OAuth access token ($($Body.grant_type) grant). $($_.Exception.Message)"
    }

    $Auth.AccessToken = ConvertTo-SecureString $Token.access_token -AsPlainText -Force
    $Auth.Expires = (Get-Date).AddSeconds($Token.expires_in)
    #? HubSpot may rotate the refresh token
    if($Token.refresh_token){ $Auth.RefreshToken = ConvertTo-SecureString $Token.refresh_token -AsPlainText -Force }
}
