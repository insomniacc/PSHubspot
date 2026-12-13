function Search-HubSpotCart {
    <#
    .SYNOPSIS
        Searches carts in HubSpot
    .DESCRIPTION
        Searches carts with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType carts.
    .EXAMPLE
        Search-HubSpotCart -Filter @{ propertyName = 'hs_cart_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 carts that have a value for hs_cart_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/carts/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'carts' @PSBoundParameters
    }
}