function Get-HubSpotListIdMapping {
    <#
    .SYNOPSIS
        Translates legacy list IDs to list IDs
    .DESCRIPTION
        Returns the current list ID of lists known by their legacy (v1 contact lists API) ID.
    .OUTPUTS
        PSCustomObject. legacyListIdsToIdsMapping (legacyListId and listId) and missingLegacyListIds.
    .EXAMPLE
        (Get-HubSpotListIdMapping -LegacyListId 5, 6).legacyListIdsToIdsMapping
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string[]]
        #The legacy list IDs
        $LegacyListId
    )

    Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/idmapping' -Method Post -Body (ConvertTo-Json -InputObject @($LegacyListId) -Compress)
}
