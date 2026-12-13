---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPriceBookItem
schema: 2.0.0
---

# Get-HubSpotPriceBookItem

## SYNOPSIS
Retrieves the items of a price book

## SYNTAX

### List (Default)
```
Get-HubSpotPriceBookItem -PriceBookId <String> [-Property <String[]>] [-Limit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotPriceBookItem -PriceBookId <String> [-Id] <String[]> [-Archived] [-Property <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns all items of a price book, or items by ID.
Each item is a product with its prices in the price book.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPriceBookItem -PriceBookId 1490277048527
```

### EXAMPLE 2
```powershell
Get-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701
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
Parameter Sets: Id
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Archived
Returns deleted items

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
The custom properties to return

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of items to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. id, priceBookId, productId, name, sku, pricing (prices), billingFrequency, status, customProperties, createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/get-price-book-items](https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/get-price-book-items)

