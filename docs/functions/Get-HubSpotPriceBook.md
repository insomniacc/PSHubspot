---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPriceBook
schema: 2.0.0
---

# Get-HubSpotPriceBook

## SYNOPSIS
Retrieves price books

## SYNTAX

### List (Default)
```
Get-HubSpotPriceBook [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotPriceBook [-Id] <String[]> [-Archived] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns all price books, or price books by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPriceBook
```

### EXAMPLE 2
```powershell
Get-HubSpotPriceBook -Id 1490277048527
```

## PARAMETERS

### -Id
The price book IDs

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
Returns deleted price books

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

### -Limit
The maximum number of price books to return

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

PSCustomObject. id, name, description, supportedCurrencies, status, customProperties, createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/guide](https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/guide)

