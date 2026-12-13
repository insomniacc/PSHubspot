---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotMarketingEvent
schema: 2.0.0
---

# Remove-HubSpotMarketingEvent

## SYNOPSIS
Deletes marketing events

## SYNTAX

### Id (Default)
```
Remove-HubSpotMarketingEvent -MarketingEventId <String[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### External
```
Remove-HubSpotMarketingEvent -ExternalEventId <String[]> -ExternalAccountId <String> [-AppId <Int64>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Deletes marketing events by ID (piped events are deleted in one batch call), or the calling app's event by its external IDs.
With -AppId, several events of that app are deleted by external ID in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEvent | Where-Object eventName -like 'Test*' | Remove-HubSpotMarketingEvent
```

### EXAMPLE 2
```powershell
Remove-HubSpotMarketingEvent -ExternalEventId 'webinar-41', 'webinar-42' -ExternalAccountId 'zoom-1' -AppId 1234
```

## PARAMETERS

### -MarketingEventId
The events' IDs (objectId)

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases: objectId

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ExternalEventId
The events' IDs in the external system (several need -AppId)

```yaml
Type: System.String[]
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

### -AppId
The ID of the app that created the events, to delete them in one batch call

```yaml
Type: System.Int64
Parameter Sets: External
Aliases:

Required: False
Position: Named
Default value: 0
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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

