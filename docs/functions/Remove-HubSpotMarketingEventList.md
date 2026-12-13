---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotMarketingEventList
schema: 2.0.0
---

# Remove-HubSpotMarketingEventList

## SYNOPSIS
Removes a list's association with a marketing event

## SYNTAX

### Id (Default)
```
Remove-HubSpotMarketingEventList -MarketingEventId <String> -ListId <String>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### External
```
Remove-HubSpotMarketingEventList -ExternalEventId <String> -ExternalAccountId <String> -ListId <String>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Removes the association between a list and a marketing event.
The list itself is kept.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotMarketingEventList -MarketingEventId 456 -ListId 12
```

## PARAMETERS

### -MarketingEventId
The event's ID (objectId)

```yaml
Type: System.String
Parameter Sets: Id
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

### -ListId
The list's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

