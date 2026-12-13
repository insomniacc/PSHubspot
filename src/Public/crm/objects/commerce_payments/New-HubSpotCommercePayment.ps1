function New-HubSpotCommercePayment {
    <#
    .SYNOPSIS
        Creates a record in HubSpot commerce payments
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType commerce_payments.
    .EXAMPLE
        New-HubSpotCommercePayment -Properties @{ hs_initial_amount = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-payments/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'commerce_payments' @PSBoundParameters
    }
}