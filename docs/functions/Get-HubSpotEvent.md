---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotEvent
schema: 2.0.0
---

# Get-HubSpotEvent

## SYNOPSIS
Retrieves event occurrences of CRM records

## SYNTAX

```
Get-HubSpotEvent [-ObjectType] <String> [[-ObjectId] <String>] [[-ObjectPropertyFilter] <Hashtable>]
 [[-EventType] <String>] [[-PropertyFilter] <Hashtable>] [[-OccurredAfter] <DateTime>]
 [[-OccurredBefore] <DateTime>] [[-EventId] <String[]>] [[-Property] <String[]>] [[-Sort] <String[]>]
 [[-Limit] <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the events (e.g custom events, email opens, page views) of a record, given by ID or by one of its property values, optionally of one event type, in a time range or with event property values.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotEvent -ObjectType contact -ObjectId 101 -EventType pe123456_signed_up
```

### EXAMPLE 2
```powershell
Get-HubSpotEvent -ObjectType contact -ObjectPropertyFilter @{ email = 'jane@example.com' } -OccurredAfter (Get-Date).AddDays(-7) -Sort -occurredAt
```

### EXAMPLE 3
```powershell
Get-HubSpotEvent -ObjectType contact -ObjectId 101 -EventType pe123456_signed_up -PropertyFilter @{ plan = 'pro' }
Returns the events with the event property plan set to pro
```

## PARAMETERS

### -ObjectType
The record's object type, e.g contact

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectId
The record's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ObjectPropertyFilter
Finds the record by property values instead of -ObjectId, e.g @{ email = 'jane@example.com' }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EventType
Returns the events of this type, see Get-HubSpotEventType

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PropertyFilter
Returns the events with these event property values

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OccurredAfter
Returns the events after this time

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OccurredBefore
Returns the events before this time

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EventId
Returns the events with these IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
The event properties to return

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Sorts the events, e.g -occurredAt for the newest first

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of events to return

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 11
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
Determines how PowerShell responds to progress updates (common parameter).

```yaml
Type: System.Management.Automation.ActionPreference
Parameter Sets: (All)
Aliases: proga

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

PSCustomObject. id, eventType, objectType, objectId, occurredAt and properties.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/guide](https://developers.hubspot.com/docs/api-reference/latest/events/guide)

