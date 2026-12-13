---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotMarketingEvent
schema: 2.0.0
---

# New-HubSpotMarketingEvent

## SYNOPSIS
Creates marketing events

## SYNTAX

### Single (Default)
```
New-HubSpotMarketingEvent -ExternalAccountId <String> -ExternalEventId <String> -Name <String>
 -Organizer <String> [-Type <String>] [-Start <DateTime>] [-End <DateTime>] [-Description <String>]
 [-Url <String>] [-CustomProperties <Hashtable>] [-Upsert] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotMarketingEvent -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Creates a marketing event, such as a webinar or conference, identified by its IDs in the external system that runs it.
-Upsert updates the calling app's event with the same external IDs if there is one.
Several events can be piped in with -InputObject, they are upserted in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotMarketingEvent -ExternalAccountId 'zoom-1' -ExternalEventId 'webinar-42' -Name 'Product tour' -Organizer 'Acme' -Type WEBINAR -Start (Get-Date).AddDays(7) -End (Get-Date).AddDays(7).AddHours(1)
```

## PARAMETERS

### -ExternalAccountId
The ID of the account in the external system

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExternalEventId
The event's ID in the external system

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The event's name

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Organizer
Who organizes the event

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
The event's type, e.g WEBINAR or CONFERENCE

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Start
When the event starts

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -End
When the event ends

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
The event's description

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Url
The event's web page

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CustomProperties
Values of the event's custom properties

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -Upsert
Updates the app's event with these external IDs if it exists

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Whole events, each with externalAccountId, externalEventId, eventName, eventOrganizer and customProperties

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. The event, or the batch's results.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

