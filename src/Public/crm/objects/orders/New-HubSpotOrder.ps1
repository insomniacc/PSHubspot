function New-HubSpotOrder {
    <#
    .SYNOPSIS
        Creates a record in HubSpot orders
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType orders.
    .EXAMPLE
        New-HubSpotOrder -Properties @{ hs_order_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'orders' @PSBoundParameters
    }
}