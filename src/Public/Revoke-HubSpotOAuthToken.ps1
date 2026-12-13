function Revoke-HubSpotOAuthToken {
    <#
    .SYNOPSIS
        Revokes an OAuth refresh token
    .DESCRIPTION
        Revokes a refresh token, so it can no longer be used to get access tokens. This uninstalls the app if it was the account's only token.
        By default it revokes the session's refresh token, using the session's app credentials.
    .EXAMPLE
        Revoke-HubSpotOAuthToken
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/authentication/oauth-tokens/revoke-token
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter()]
        [securestring]
        #The refresh token, by default the session's
        $RefreshToken,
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
    if(-not $RefreshToken){ $RefreshToken = $Auth.RefreshToken }
    if(-not $ClientId){ $ClientId = $Auth.ClientId }
    if(-not $ClientSecret){ $ClientSecret = $Auth.ClientSecret }
    if(-not ($RefreshToken -and $ClientId -and $ClientSecret)){ throw 'Give -RefreshToken, -ClientId and -ClientSecret, or set an OAuth app with a refresh token with Set-HubSpotAuth' }

    if($PSCmdlet.ShouldProcess("app $ClientId", 'Revoke refresh token')){
        $Body = @{
            token           = [System.Net.NetworkCredential]::new('', $RefreshToken).Password
            token_type_hint = 'refresh_token'
            client_id       = $ClientId
            client_secret   = [System.Net.NetworkCredential]::new('', $ClientSecret).Password
        }
        Invoke-HubSpotOAuthRequest -Path 'token/revoke' -Body $Body
    }
}
