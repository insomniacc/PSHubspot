function Search-HubSpotLineItem {
    <#
    .SYNOPSIS
        Searches line items in HubSpot
    .DESCRIPTION
        Searches line items with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType line_items.
    .EXAMPLE
        Search-HubSpotLineItem -Filter @{ propertyName = 'name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 line items that have a value for name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/line-items/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'line_items' @PSBoundParameters
    }
}