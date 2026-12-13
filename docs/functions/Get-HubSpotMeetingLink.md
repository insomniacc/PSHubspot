---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMeetingLink
schema: 2.0.0
---

# Get-HubSpotMeetingLink

## SYNOPSIS
Retrieves meeting scheduler links

## SYNTAX

### List (Default)
```
Get-HubSpotMeetingLink [-Name <String>] [-OrganizerUserId <String>] [-Type <String>] [-Limit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Slug
```
Get-HubSpotMeetingLink [-Slug] <String> -TimeZone <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the account's meeting links, or the booking information of one link by its slug: its settings, form fields and the busy times of its users.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMeetingLink -Type ROUND_ROBIN_CALENDAR
```

### EXAMPLE 2
```powershell
Get-HubSpotMeetingLink -Slug jane-doe -TimeZone Europe/London
```

## PARAMETERS

### -Slug
The link's slug, the end of its URL

```yaml
Type: System.String
Parameter Sets: Slug
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -TimeZone
The time zone of the busy times, e.g Europe/London

```yaml
Type: System.String
Parameter Sets: Slug
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
Links with this name

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OrganizerUserId
Links of this organizer's user ID

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
Links of this type

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of links to return

```yaml
Type: System.Int32
Parameter Sets: List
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

PSCustomObject. The meeting links (id, slug, link, name, type, organizerUserId, userIdsOfLinkMembers), or with -Slug: linkId, linkType, isOffline, customParams (durations and buffer time in milliseconds, availability, formFields, legalConsentOptions), allUsersBusyTimes and linkAvailability.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-links](https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-links)

[https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-slug](https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-slug)

