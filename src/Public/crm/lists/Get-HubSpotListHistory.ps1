function Get-HubSpotListHistory {
    <#
    .SYNOPSIS
        Retrieves a list's size and edit history
    .DESCRIPTION
        Returns how a list's size changed, and when it was edited, between two dates. This API needs an OAuth app.
    .OUTPUTS
        PSCustomObject. The list's history.
    .EXAMPLE
        Get-HubSpotListHistory -ListId 12 -StartDate (Get-Date).AddDays(-30) -EndDate (Get-Date)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId,
        [Parameter(Mandatory)]
        [datetime]
        #The start of the period
        $StartDate,
        [Parameter(Mandatory)]
        [datetime]
        #The end of the period
        $EndDate
    )

    process {
        $Query = @{ startDate = $StartDate.ToUniversalTime().ToString('o'); endDate = $EndDate.ToUniversalTime().ToString('o') }
        Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/size-and-edits-history/between" -Query $Query
    }
}
