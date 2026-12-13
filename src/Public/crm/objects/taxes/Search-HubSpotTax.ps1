function Search-HubSpotTax {
    <#
    .SYNOPSIS
        Searches taxes in HubSpot
    .DESCRIPTION
        Searches taxes with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType taxes.
    .EXAMPLE
        Search-HubSpotTax -Filter @{ propertyName = 'hs_label'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 taxes that have a value for hs_label
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/taxes/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'taxes' @PSBoundParameters
    }
}