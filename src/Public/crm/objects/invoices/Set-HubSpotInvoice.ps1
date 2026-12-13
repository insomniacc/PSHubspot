function Set-HubSpotInvoice {
    <#
    .SYNOPSIS
        Updates a record in HubSpot invoices
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType invoices.
    .EXAMPLE
        Set-HubSpotInvoice -Id 123 -Properties @{ hs_currency = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/invoices/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'invoices' @PSBoundParameters
    }
}