function Search-HubSpotInvoice {
    <#
    .SYNOPSIS
        Searches invoices in HubSpot
    .DESCRIPTION
        Searches invoices with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType invoices.
    .EXAMPLE
        Search-HubSpotInvoice -Filter @{ propertyName = 'hs_currency'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 invoices that have a value for hs_currency
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/invoices/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'invoices' @PSBoundParameters
    }
}