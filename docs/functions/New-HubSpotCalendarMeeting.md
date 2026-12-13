---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCalendarMeeting
schema: 2.0.0
---

# New-HubSpotCalendarMeeting

## SYNOPSIS
Creates a meeting with an event in the organizer's calendar

## SYNTAX

```
New-HubSpotCalendarMeeting [-OrganizerUserId] <String> [-OwnerId] <String> [-Title] <String>
 [-StartTime] <DateTime> [-EndTime] <DateTime> [-TimeZone] <String> [[-Outcome] <String>]
 [[-Associations] <Hashtable[]>] [[-Reminder] <Hashtable[]>] [-IncludeInviteDescription]
 [[-Properties] <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a meeting record and its event in the organizer's calendar.
The organizer needs a connected calendar: without one HubSpot answers "There was a problem with the request."

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotCalendarMeeting -OrganizerUserId 51005861 -OwnerId 51005861 -Title 'Kick-off' -StartTime '2026-12-15 10:00' -EndTime '2026-12-15 10:30' -TimeZone Europe/London -Associations @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 200 }) }
```

## PARAMETERS

### -OrganizerUserId
The organizer's user ID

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

### -OwnerId
The meeting owner's ID (see Get-HubSpotOwner)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Title
The meeting's title

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StartTime
The meeting's start

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EndTime
The meeting's end

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: True
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TimeZone
The meeting's time zone, e.g Europe/London

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Outcome
The meeting's outcome

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: SCHEDULED
Accept pipeline input: False
Accept wildcard characters: False
```

### -Associations
Records to associate with, e.g @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 200 }) } for a contact

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Reminder
Email reminders, e.g @{ numberOfTimeUnits = 1; timeUnit = 'HOURS' } (MINUTES, HOURS, DAYS or WEEKS)

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludeInviteDescription
Includes the invite's description in the reminders

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other meeting properties, e.g @{ hs_meeting_body = 'Agenda'; hs_meeting_location = 'Office' }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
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

PSCustomObject. id, properties, createdAt and lastUpdatedAt of the meeting record.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/calendar/create-calendar-event](https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/calendar/create-calendar-event)

