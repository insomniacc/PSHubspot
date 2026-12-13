function Get-HubSpotDiscount {
    <#
    .SYNOPSIS
        Retrieves discounts from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all discounts.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType discounts.
    .EXAMPLE
        Get-HubSpotDiscount -Limit 10 -Properties hs_label
        Returns 10 discounts with the hs_label property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/discounts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'discounts' @PSBoundParameters
    }
}