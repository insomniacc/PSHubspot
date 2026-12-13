function New-HubSpotInvoice {
    <#
    .SYNOPSIS
        Creates a record in HubSpot invoices
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType invoices.
    .EXAMPLE
        New-HubSpotInvoice -Properties @{ hs_currency = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/invoices/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'invoices' @PSBoundParameters
    }
}