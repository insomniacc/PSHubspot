function Set-HubSpotTax {
    <#
    .SYNOPSIS
        Updates a record in HubSpot taxes
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType taxes.
    .EXAMPLE
        Set-HubSpotTax -Id 123 -Properties @{ hs_label = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/taxes/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'taxes' @PSBoundParameters
    }
}