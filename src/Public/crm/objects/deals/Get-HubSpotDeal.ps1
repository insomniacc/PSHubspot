function Get-HubSpotDeal {
    <#
    .SYNOPSIS
        Retrieves deals from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all deals.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType deals.
    .EXAMPLE
        Get-HubSpotDeal -Limit 10 -Properties dealname
        Returns 10 deals with the dealname property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deals/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'deals' @PSBoundParameters
    }
}