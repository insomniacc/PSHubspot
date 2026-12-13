---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Resolve-HubSpotTimelineEventType
schema: 2.0.0
---

# Resolve-HubSpotTimelineEventType

## SYNOPSIS
Finds the app and event type IDs of a developer project's timeline events

## SYNTAX

```
Resolve-HubSpotTimelineEventType [-DeveloperSymbol] <String> [-ProjectName] <String>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Resolves a developer project's timeline event types to their IDs.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Resolve-HubSpotTimelineEventType -DeveloperSymbol 'acme' -ProjectName 'orders-app'
```

## PARAMETERS

### -DeveloperSymbol
The developer account's symbol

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

### -ProjectName
The project's name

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

PSCustomObject. The resolved app and event types.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide](https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide)

