function Get-HubSpotListConversion {
    <#
    .SYNOPSIS
        Retrieves when an active list is converted to a static list
    .DESCRIPTION
        Returns a list's scheduled conversion from DYNAMIC (active) to MANUAL (static), or when it was converted.
    .OUTPUTS
        PSCustomObject. listId, requestedConversionTime and convertedAt.
    .EXAMPLE
        Get-HubSpotListConversion -ListId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/schedule-conversion"
    }
}
