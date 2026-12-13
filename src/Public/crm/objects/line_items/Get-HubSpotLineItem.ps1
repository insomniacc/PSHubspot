function Get-HubSpotLineItem {
    <#
    .SYNOPSIS
        Retrieves line items from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all line items.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType line_items.
    .EXAMPLE
        Get-HubSpotLineItem -Limit 10 -Properties name
        Returns 10 line items with the name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/line-items/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'line_items' @PSBoundParameters
    }
}