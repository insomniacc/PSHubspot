---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotMarketingEvent
schema: 2.0.0
---

# Set-HubSpotMarketingEvent

## SYNOPSIS
Updates marketing events

## SYNTAX

### Id (Default)
```
Set-HubSpotMarketingEvent -MarketingEventId <String> [-Name <String>] [-Organizer <String>] [-Type <String>]
 [-Start <DateTime>] [-End <DateTime>] [-Description <String>] [-Url <String>] [-Cancelled <Boolean>]
 [-CustomProperties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### External
```
Set-HubSpotMarketingEvent -ExternalEventId <String> -ExternalAccountId <String> [-Name <String>]
 [-Organizer <String>] [-Type <String>] [-Start <DateTime>] [-End <DateTime>] [-Description <String>]
 [-Url <String>] [-Cancelled <Boolean>] [-CustomProperties <Hashtable>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
Set-HubSpotMarketingEvent -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Updates a marketing event, by its ID or by its external IDs (only events of the calling app).
Several events can be piped in with -InputObject (each with objectId), they are updated in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotMarketingEvent -MarketingEventId 123 -Description 'Now with live Q&A'
```

### EXAMPLE 2
```powershell
Set-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1' -Start (Get-Date).AddDays(8) -End (Get-Date).AddDays(8).AddHours(1)
```

## PARAMETERS

### -MarketingEventId
The event's ID (objectId)

```yaml
Type: System.String
Parameter Sets: Id
Aliases: objectId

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
Parameter Sets: External
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExternalAccountId
The ID of the account in the external system

```yaml
Type: System.String
Parameter Sets: External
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
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Organizer
Who organizes the event

```yaml
Type: System.String
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
The event's type

```yaml
Type: System.String
Parameter Sets: Id, External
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
Parameter Sets: Id, External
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
Parameter Sets: Id, External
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
Parameter Sets: Id, External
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
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Cancelled
Whether the event is cancelled

```yaml
Type: System.Nullable`1[System.Boolean]
Parameter Sets: Id, External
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
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Whole updates, each with objectId and customProperties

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

