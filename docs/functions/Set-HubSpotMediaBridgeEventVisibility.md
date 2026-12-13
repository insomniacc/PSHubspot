---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotMediaBridgeEventVisibility
schema: 2.0.0
---

# Set-HubSpotMediaBridgeEventVisibility

## SYNOPSIS
Sets where a media bridge app's events are shown

## SYNTAX

```
Set-HubSpotMediaBridgeEventVisibility [-AppId] <String> [-EventType] <String> [[-ShowInTimeline] <Boolean>]
 [[-ShowInReporting] <Boolean>] [[-ShowInWorkflows] <Boolean>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Shows or hides an event type of the app in timelines, reporting and workflows.
Only the given settings change.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotMediaBridgeEventVisibility -AppId 123456 -EventType ATTENTION_SPAN -ShowInTimeline $false
```

### EXAMPLE 2
```powershell
Set-HubSpotMediaBridgeEventVisibility -AppId 123456 -EventType ALL -ShowInWorkflows $true
```

## PARAMETERS

### -AppId
The app's ID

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

### -EventType
The event type to change

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ShowInTimeline
Shows the events on record timelines

```yaml
Type: System.Boolean
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -ShowInReporting
Makes the events available to reports

```yaml
Type: System.Boolean
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -ShowInWorkflows
Makes the events available to workflows

```yaml
Type: System.Boolean
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: False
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

PSCustomObject. The changed settings.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/update-event-visibility](https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/update-event-visibility)

