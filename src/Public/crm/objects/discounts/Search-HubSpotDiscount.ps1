function Search-HubSpotDiscount {
    <#
    .SYNOPSIS
        Searches discounts in HubSpot
    .DESCRIPTION
        Searches discounts with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType discounts.
    .EXAMPLE
        Search-HubSpotDiscount -Filter @{ propertyName = 'hs_label'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 discounts that have a value for hs_label
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/discounts/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'discounts' @PSBoundParameters
    }
}