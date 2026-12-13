function Set-HubSpotDeal {
    <#
    .SYNOPSIS
        Updates a record in HubSpot deals
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType deals.
    .EXAMPLE
        Set-HubSpotDeal -Id 123 -Properties @{ dealname = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'deals' @PSBoundParameters
    }
}