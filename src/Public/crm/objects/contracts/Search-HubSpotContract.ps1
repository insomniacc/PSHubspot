function Search-HubSpotContract {
    <#
    .SYNOPSIS
        Searches contracts in HubSpot
    .DESCRIPTION
        Searches contracts with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType contracts.
    .EXAMPLE
        Search-HubSpotContract -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 contracts that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contracts/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'contracts' @PSBoundParameters
    }
}