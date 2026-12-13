function Set-HubSpotFee {
    <#
    .SYNOPSIS
        Updates a record in HubSpot fees
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType fees.
    .EXAMPLE
        Set-HubSpotFee -Id 123 -Properties @{ hs_label = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/fees/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'fees' @PSBoundParameters
    }
}