function Get-HubSpotAccount {
    <#
    .SYNOPSIS
        Retrieves the account's details
    .DESCRIPTION
        Returns the account's ID (portalId), type, time zone, currencies, data hosting location and UI domain.
    .OUTPUTS
        PSCustomObject. The account's details.
    .EXAMPLE
        Get-HubSpotAccount
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/account-information/guide
    #>
    [CmdletBinding()]
    param ()

    Invoke-HubSpotRestMethod -Uri 'account-info/2026-09/details'
}
