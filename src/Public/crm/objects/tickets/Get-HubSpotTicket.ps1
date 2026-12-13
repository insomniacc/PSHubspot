function Get-HubSpotTicket {
    <#
    .SYNOPSIS
        Retrieves tickets from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all tickets.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType tickets.
    .EXAMPLE
        Get-HubSpotTicket -Limit 10 -Properties subject
        Returns 10 tickets with the subject property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/tickets/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'tickets' @PSBoundParameters
    }
}