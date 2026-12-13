---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMediaBridgeEventVisibility
schema: 2.0.0
---

# Get-HubSpotMediaBridgeEventVisibility

## SYNOPSIS
Retrieves where a media bridge app's events are shown

## SYNTAX

```
Get-HubSpotMediaBridgeEventVisibility [-AppId] <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns, for each media event type of the app, whether its events are shown in timelines, reporting and workflows.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMediaBridgeEventVisibility -AppId 123456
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

PSCustomObject. eventType, showInTimeline, showInReporting, showInWorkflows and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/get-event-visibility](https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/get-event-visibility)

