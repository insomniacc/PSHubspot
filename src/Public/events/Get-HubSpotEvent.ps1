function Get-HubSpotEvent {
    <#
    .SYNOPSIS
        Retrieves event occurrences of CRM records
    .DESCRIPTION
        Returns the events (e.g custom events, email opens, page views) of a record, given by ID or by one of its property values, optionally of one event type, in a time range or with event property values.
    .OUTPUTS
        PSCustomObject. id, eventType, objectType, objectId, occurredAt and properties.
    .EXAMPLE
        Get-HubSpotEvent -ObjectType contact -ObjectId 101 -EventType pe123456_signed_up
    .EXAMPLE
        Get-HubSpotEvent -ObjectType contact -ObjectPropertyFilter @{ email = 'jane@example.com' } -OccurredAfter (Get-Date).AddDays(-7) -Sort -occurredAt
    .EXAMPLE
        Get-HubSpotEvent -ObjectType contact -ObjectId 101 -EventType pe123456_signed_up -PropertyFilter @{ plan = 'pro' }
        Returns the events with the event property plan set to pro
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The record's object type, e.g contact
        $ObjectType,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The record's ID
        $ObjectId,
        [Parameter()]
        [hashtable]
        #Finds the record by property values instead of -ObjectId, e.g @{ email = 'jane@example.com' }
        $ObjectPropertyFilter,
        [Parameter()]
        [string]
        #Returns the events of this type, see Get-HubSpotEventType
        $EventType,
        [Parameter()]
        [hashtable]
        #Returns the events with these event property values
        $PropertyFilter,
        [Parameter()]
        [datetime]
        #Returns the events after this time
        $OccurredAfter,
        [Parameter()]
        [datetime]
        #Returns the events before this time
        $OccurredBefore,
        [Parameter()]
        [string[]]
        #Returns the events with these IDs
        $EventId,
        [Parameter()]
        [string[]]
        #The event properties to return
        $Property,
        [Parameter()]
        [string[]]
        #Sorts the events, e.g -occurredAt for the newest first
        $Sort,
        [Parameter()]
        [int]
        #The maximum number of events to return
        $Limit = 0
    )

    process {
        $Query = @{ objectType = $ObjectType; objectId = $ObjectId; eventType = $EventType; id = $EventId; properties = $Property; sort = $Sort; limit = 100 }
        if($OccurredAfter){ $Query.occurredAfter = $OccurredAfter.ToUniversalTime().ToString('o') }
        if($OccurredBefore){ $Query.occurredBefore = $OccurredBefore.ToUniversalTime().ToString('o') }
        if($ObjectPropertyFilter){ foreach($Key in $ObjectPropertyFilter.Keys){ $Query["objectProperty.$Key"] = $ObjectPropertyFilter[$Key] } }
        if($PropertyFilter){ foreach($Key in $PropertyFilter.Keys){ $Query["property.$Key"] = $PropertyFilter[$Key] } }
        Invoke-HubSpotRestMethod -Uri 'events/event-occurrences/2026-09' -Query $Query -Paginate -Limit $Limit
    }
}
