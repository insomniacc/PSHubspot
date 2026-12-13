function Get-HubSpotCart {
    <#
    .SYNOPSIS
        Retrieves carts from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all carts.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType carts.
    .EXAMPLE
        Get-HubSpotCart -Limit 10 -Properties hs_cart_name
        Returns 10 carts with the hs_cart_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/carts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'carts' @PSBoundParameters
    }
}