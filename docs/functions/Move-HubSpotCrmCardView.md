---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Move-HubSpotCrmCardView
schema: 2.0.0
---

# Move-HubSpotCrmCardView

## SYNOPSIS
Moves a classic CRM card's views to an app card

## SYNTAX

```
Move-HubSpotCrmCardView [-AppId] <String> [-LegacyCrmCardId] <Int64> [-AppCardId] <Int64>
 [[-HelpdeskAppCardId] <Int64>] [[-TabAppCardId] <Int64>] [-AllowDuplicateAppCardIds]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Migrates where a classic CRM card is shown on record pages to an app card (UI extension) that replaces it.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Move-HubSpotCrmCardView -AppId 123456 -LegacyCrmCardId 789 -AppCardId 1011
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

### -LegacyCrmCardId
The classic CRM card's ID

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -AppCardId
The ID of the app card that replaces it on record pages

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -HelpdeskAppCardId
The ID of the app card that replaces it in the help desk

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -TabAppCardId
The ID of the app card that replaces it in record tabs

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -AllowDuplicateAppCardIds
Allows the same app card in more than one place

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

PSCustomObject. The migration's result.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide)

