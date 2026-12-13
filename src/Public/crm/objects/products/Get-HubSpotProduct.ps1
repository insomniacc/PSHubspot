function Get-HubSpotProduct {
    <#
    .SYNOPSIS
        Retrieves products from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all products.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType products.
    .EXAMPLE
        Get-HubSpotProduct -Limit 10 -Properties name
        Returns 10 products with the name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/products/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'products' @PSBoundParameters
    }
}