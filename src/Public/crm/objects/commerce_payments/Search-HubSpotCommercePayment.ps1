function Search-HubSpotCommercePayment {
    <#
    .SYNOPSIS
        Searches commerce payments in HubSpot
    .DESCRIPTION
        Searches commerce payments with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType commerce_payments.
    .EXAMPLE
        Search-HubSpotCommercePayment -Filter @{ propertyName = 'hs_initial_amount'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 commerce payments that have a value for hs_initial_amount
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-payments/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'commerce_payments' @PSBoundParameters
    }
}