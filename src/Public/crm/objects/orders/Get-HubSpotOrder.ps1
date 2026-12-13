function Get-HubSpotOrder {
    <#
    .SYNOPSIS
        Retrieves orders from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all orders.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType orders.
    .EXAMPLE
        Get-HubSpotOrder -Limit 10 -Properties hs_order_name
        Returns 10 orders with the hs_order_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'orders' @PSBoundParameters
    }
}