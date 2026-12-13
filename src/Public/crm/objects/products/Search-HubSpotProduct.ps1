function Search-HubSpotProduct {
    <#
    .SYNOPSIS
        Searches products in HubSpot
    .DESCRIPTION
        Searches products with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType products.
    .EXAMPLE
        Search-HubSpotProduct -Filter @{ propertyName = 'name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 products that have a value for name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/products/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'products' @PSBoundParameters
    }
}