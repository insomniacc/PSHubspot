---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPriceBookItem
schema: 2.0.0
---

# Set-HubSpotPriceBookItem

## SYNOPSIS
Updates price book items

## SYNTAX

```
Set-HubSpotPriceBookItem [-PriceBookId] <String> [-Id] <String[]> [[-Price] <Hashtable>]
 [[-BillingFrequency] <String>] [[-BillingPeriod] <String>] [[-CustomProperties] <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets the prices and billing of price book items in one batch call.
The price book must be inactive, see Disable-HubSpotPriceBook.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701 -Price @{ USD = 49.99; EUR = 45 }
```

### EXAMPLE 2
```powershell
Get-HubSpotPriceBookItem -PriceBookId 1490277048527 | Set-HubSpotPriceBookItem -PriceBookId 1490277048527 -BillingFrequency MONTHLY
```

## PARAMETERS

### -PriceBookId
The price book ID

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

### -Id
The item IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Price
The prices by currency code, e.g @{ USD = 49.99 }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -BillingFrequency
How often a recurring item is billed

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -BillingPeriod
The term of a recurring item as an ISO 8601 duration, e.g P12M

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

### -CustomProperties
Custom property values

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: @{}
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

PSCustomObject. The updated price book items.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-update-price-book-items](https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-update-price-book-items)

