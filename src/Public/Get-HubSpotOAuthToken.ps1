function Get-HubSpotOAuthToken {
    <#
    .SYNOPSIS
        Retrieves an OAuth token's details
    .DESCRIPTION
        Returns whether an OAuth access or refresh token is valid, with its app, account, user, scopes and expiry.
        By default it checks the session's OAuth access token, using the session's app credentials.
    .OUTPUTS
        PSCustomObject. The token's details.
    .EXAMPLE
        Get-HubSpotOAuthToken
    .EXAMPLE
        Get-HubSpotOAuthToken -Token $RefreshToken -TokenType refresh_token -ClientId $ClientId -ClientSecret $ClientSecret
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/authentication/oauth-tokens/token-introspect
    #>
    [CmdletBinding()]
    param (
        [Parameter()]
        [securestring]
        #The token, by default the session's OAuth access token
        $Token,
        [Parameter()]
        [ValidateSet('access_token', 'refresh_token')]
        [string]
        #The kind of token
        $TokenType = 'access_token',
        [Parameter()]
        [string]
        #The app's client ID, by default the session's
        $ClientId,
        [Parameter()]
        [securestring]
        #The app's client secret, by default the session's
        $ClientSecret
    )

    $Auth = Get-HubSpotAuth
    if(-not $Token){
        #? Renews the session's token first if it is about to expire, so the current one is checked
        if($Auth.Type -eq 'OAuth'){ Assert-HubSpotAuth }
        $Token = $Auth.AccessToken
    }
    if(-not $ClientId){ $ClientId = $Auth.ClientId }
    if(-not $ClientSecret){ $ClientSecret = $Auth.ClientSecret }
    if(-not ($Token -and $ClientId -and $ClientSecret)){ throw 'Give -Token, -ClientId and -ClientSecret, or set an OAuth app with Set-HubSpotAuth' }

    $Body = @{
        token           = [System.Net.NetworkCredential]::new('', $Token).Password
        token_type_hint = $TokenType
        client_id       = $ClientId
        client_secret   = [System.Net.NetworkCredential]::new('', $ClientSecret).Password
    }
    Invoke-HubSpotOAuthRequest -Path 'token/introspect' -Body $Body
}
