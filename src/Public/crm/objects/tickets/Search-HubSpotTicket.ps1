function Search-HubSpotTicket {
    <#
    .SYNOPSIS
        Searches tickets in HubSpot
    .DESCRIPTION
        Searches tickets with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType tickets.
    .EXAMPLE
        Search-HubSpotTicket -Filter @{ propertyName = 'subject'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 tickets that have a value for subject
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/tickets/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'tickets' @PSBoundParameters
    }
}