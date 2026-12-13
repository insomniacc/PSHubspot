function New-HubSpotDeal {
    <#
    .SYNOPSIS
        Creates a record in HubSpot deals
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType deals.
    .EXAMPLE
        New-HubSpotDeal -Properties @{ dealname = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'deals' @PSBoundParameters
    }
}