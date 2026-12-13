function Get-HubSpotUserRole {
    <#
    .SYNOPSIS
        Retrieves the account's user roles
    .DESCRIPTION
        Returns the roles that can be given to users (Starter, Professional and Enterprise accounts).
    .OUTPUTS
        PSCustomObject. Roles with id, name and requiresBillingWrite.
    .EXAMPLE
        Get-HubSpotUserRole
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding()]
    param ()

    (Invoke-HubSpotRestMethod -Uri 'settings/users/2026-09/roles').results
}
