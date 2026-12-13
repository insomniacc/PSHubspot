function Set-HubSpotDiscount {
    <#
    .SYNOPSIS
        Updates a record in HubSpot discounts
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType discounts.
    .EXAMPLE
        Set-HubSpotDiscount -Id 123 -Properties @{ hs_label = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/discounts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'discounts' @PSBoundParameters
    }
}