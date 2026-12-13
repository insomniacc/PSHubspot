---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotPriceBookItem
schema: 2.0.0
---

# Remove-HubSpotPriceBookItem

## SYNOPSIS
Removes items from a price book

## SYNTAX

```
Remove-HubSpotPriceBookItem -PriceBookId <String> [-Id] <String[]> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Archives price book items in one batch call, the products themselves are kept.
The price book must be inactive, see Disable-HubSpotPriceBook.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701
```

### EXAMPLE 2
```powershell
Get-HubSpotPriceBookItem -PriceBookId 1490277048527 | Remove-HubSpotPriceBookItem -PriceBookId 1490277048527
```

## PARAMETERS

### -PriceBookId
The price book ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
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
Position: 1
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-archive-price-book-items](https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-archive-price-book-items)

