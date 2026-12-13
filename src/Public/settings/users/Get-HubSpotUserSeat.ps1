function Get-HubSpotUserSeat {
    <#
    .SYNOPSIS
        Retrieves the account's paid seats
    .DESCRIPTION
        Returns the account's seat types and how many are used, for New-HubSpotUser -SeatNames and Set-HubSpotUser -SeatNames.
    .OUTPUTS
        PSCustomObject. The seats.
    .EXAMPLE
        Get-HubSpotUserSeat
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding()]
    param ()

    (Invoke-HubSpotRestMethod -Uri 'settings/users/2026-09/seats').results
}
