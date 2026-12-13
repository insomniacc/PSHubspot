function Get-HubSpotApiUsage {
    <#
    .SYNOPSIS
        Retrieves the account's daily private app API usage
    .DESCRIPTION
        Returns how many of the daily private app API calls are used, the limit, and when the count resets.
    .OUTPUTS
        PSCustomObject. Usage with name, usageLimit, currentUsage and resetsAt.
    .EXAMPLE
        Get-HubSpotApiUsage
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/account-information/guide
    #>
    [CmdletBinding()]
    param ()

    (Invoke-HubSpotRestMethod -Uri 'account-info/2026-09/api-usage/daily/private-apps').results
}
