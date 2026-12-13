---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotCampaignBudgetItem
schema: 2.0.0
---

# Remove-HubSpotCampaignBudgetItem

## SYNOPSIS
Deletes a campaign's budget or spend item

## SYNTAX

```
Remove-HubSpotCampaignBudgetItem [-CampaignId] <String> [-ItemId] <String> [-Spend]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Deletes a budget item, or with -Spend a spend item, from a campaign.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotCampaignBudgetItem -CampaignId $Guid -ItemId 5 -Spend
```

## PARAMETERS

### -CampaignId
The campaign's GUID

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

### -ItemId
The item's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Spend
Deletes a spend item instead of a budget item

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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/delete-budget-item](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/delete-budget-item)

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/delete-spend-item](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/delete-spend-item)

