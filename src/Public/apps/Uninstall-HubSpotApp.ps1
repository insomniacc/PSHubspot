function Uninstall-HubSpotApp {
    <#
    .SYNOPSIS
        Uninstalls the OAuth app from the account
    .DESCRIPTION
        Uninstalls the app whose OAuth access token the session uses from the account it is installed in.
    .EXAMPLE
        Uninstall-HubSpotApp
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/app-management/app-uninstalls/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param ()

    if($PSCmdlet.ShouldProcess('the authenticated app', 'Uninstall')){
        Invoke-HubSpotRestMethod -Uri 'appinstalls/2026-09/external-install' -Method Delete
    }
}
