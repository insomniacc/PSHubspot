function Get-HubSpotAuth {
    <#
    .SYNOPSIS
        Returns the HubSpot authentication set in the current session
    .DESCRIPTION
        Returns the module scope authentication set with Set-HubSpotAuth. Secrets are kept as SecureStrings.
        The object can be passed back to Set-HubSpotAuth, e.g in another runspace.
    .EXAMPLE
        Get-HubSpotAuth
    .LINK
        https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview
    #>
    [CmdletBinding()]
    param ()

    $Script:HubSpotAuth
}
