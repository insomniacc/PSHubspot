function Set-HubSpotCommercePayment {
    <#
    .SYNOPSIS
        Updates a record in HubSpot commerce payments
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType commerce_payments.
    .EXAMPLE
        Set-HubSpotCommercePayment -Id 123 -Properties @{ hs_initial_amount = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-payments/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'commerce_payments' @PSBoundParameters
    }
}