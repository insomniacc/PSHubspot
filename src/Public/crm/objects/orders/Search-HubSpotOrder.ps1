function Search-HubSpotOrder {
    <#
    .SYNOPSIS
        Searches orders in HubSpot
    .DESCRIPTION
        Searches orders with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType orders.
    .EXAMPLE
        Search-HubSpotOrder -Filter @{ propertyName = 'hs_order_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 orders that have a value for hs_order_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'orders' @PSBoundParameters
    }
}