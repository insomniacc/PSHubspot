---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotMeetingBooking
schema: 2.0.0
---

# New-HubSpotMeetingBooking

## SYNOPSIS
Books a meeting through a meeting link

## SYNTAX

```
New-HubSpotMeetingBooking [-Slug] <String> [-StartTime] <DateTime> [-Duration] <Int32> [-Email] <String>
 [-FirstName] <String> [-LastName] <String> [[-TimeZone] <String>] [[-Locale] <String>]
 [[-GuestEmail] <String[]>] [[-FormField] <Hashtable>] [[-Consent] <Hashtable>]
 [[-LikelyAvailableUserId] <String[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Books a meeting as a visitor would on the meeting link's page.
Without a connected calendar the meeting is booked offline (isOffline, no calendar event).
Find free times with Get-HubSpotMeetingLinkAvailability, and the link's form fields and consent checkboxes with Get-HubSpotMeetingLink -Slug.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotMeetingBooking -Slug jane-doe -StartTime '2026-12-15 10:00' -Duration 30 -Email maria@example.com -FirstName Maria -LastName Garcia -TimeZone Europe/London
```

## PARAMETERS

### -Slug
The link's slug, the end of its URL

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

### -StartTime
The meeting's start

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Duration
The meeting's length in minutes, one of the link's durations

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Email
The guest's email

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FirstName
The guest's first name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LastName
The guest's last name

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

### -TimeZone
The guest's time zone, e.g Europe/London

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Locale
The guest's locale, e.g en-us

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GuestEmail
Other guests' emails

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

### -FormField
Answers to the link's form fields by field name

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

### -Consent
Consent by communicationTypeId, e.g @{ '12345' = $true }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 11
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -LikelyAvailableUserId
The IDs of the users likely to be free, for round robin links

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 12
Default value: @()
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

PSCustomObject. calendarEventId, contactId, start, end, duration, subject, isOffline and the booking's form fields.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/create-meeting](https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/create-meeting)

