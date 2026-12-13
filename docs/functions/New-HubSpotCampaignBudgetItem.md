---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCampaignBudgetItem
schema: 2.0.0
---

# New-HubSpotCampaignBudgetItem

## SYNOPSIS
Adds a budget or spend item to a campaign

## SYNTAX

```
New-HubSpotCampaignBudgetItem [-CampaignId] <String> [-Name] <String> [-Amount] <Double> [-Order] <Int32>
 [[-Description] <String>] [-Spend] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Adds a planned cost (budget item), or with -Spend an actual cost (spend item), to a campaign.
Amounts are in the campaign's currency.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotCampaignBudgetItem -CampaignId $Guid -Name 'Paid social' -Amount 2500 -Order 1
```

### EXAMPLE 2
```powershell
New-HubSpotCampaignBudgetItem -CampaignId $Guid -Name 'LinkedIn ads, March' -Amount 800 -Order 1 -Spend
```

## PARAMETERS

### -CampaignId
The campaign's GUID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The item's name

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

### -Amount
The amount

```yaml
Type: System.Double
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Order
The item's position in the list

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
The item's description

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Spend
Adds a spend item instead of a budget item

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

PSCustomObject. The item.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/create-budget-item](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/create-budget-item)

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/create-spend-item](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/create-spend-item)

