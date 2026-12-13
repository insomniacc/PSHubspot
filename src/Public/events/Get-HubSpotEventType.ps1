function Get-HubSpotEventType {
    <#
    .SYNOPSIS
        Lists the event types that can be retrieved
    .DESCRIPTION
        Returns the names of HubSpot's event types that Get-HubSpotEvent can return (a new custom event may not be listed: use its fullyQualifiedName).
    .OUTPUTS
        String. The event type names.
    .EXAMPLE
        Get-HubSpotEventType | Where-Object { $_ -like '*email*' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/retrieve-events/get-event-types
    #>
    [CmdletBinding()]
    param ()

    (Invoke-HubSpotRestMethod -Uri 'events/event-occurrences/2026-09/event-types').eventTypes
}
