---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMeetingLinkAvailability
schema: 2.0.0
---

# Get-HubSpotMeetingLinkAvailability

## SYNOPSIS
Retrieves the free times of a meeting link

## SYNTAX

```
Get-HubSpotMeetingLinkAvailability [-Slug] <String> -TimeZone <String> [-MonthOffset <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the times a meeting link can be booked in a month, by default the current month.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMeetingLinkAvailability -Slug jane-doe -TimeZone Europe/London -MonthOffset 1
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
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -TimeZone
The time zone, e.g Europe/London

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MonthOffset
Months after the current month, e.g 1 for next month

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

PSCustomObject. linkAvailability (linkAvailabilityByDuration, keyed by meeting length in milliseconds, with availabilities in epoch milliseconds, and hasMore) and allUsersBusyTimes.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-availability](https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-availability)

