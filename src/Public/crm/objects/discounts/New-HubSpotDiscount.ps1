function New-HubSpotDiscount {
    <#
    .SYNOPSIS
        Creates a record in HubSpot discounts
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType discounts.
    .EXAMPLE
        New-HubSpotDiscount -Properties @{ hs_label = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/discounts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'discounts' @PSBoundParameters
    }
}