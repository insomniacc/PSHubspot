---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotExchangeRate
schema: 2.0.0
---

# Set-HubSpotExchangeRate

## SYNOPSIS
Updates an exchange rate

## SYNTAX

### Single (Default)
```
Set-HubSpotExchangeRate [-ExchangeRateId] <String> [-ConversionRate] <Double> [-EffectiveAt <DateTime>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
Set-HubSpotExchangeRate -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Changes an exchange rate's conversion rate or when it takes effect.
Several rates can be piped in with -InputObject, they are updated in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotExchangeRate -ExchangeRateId 123 -ConversionRate 0.87
```

### EXAMPLE 2
```powershell
Get-HubSpotExchangeRate -Current | ForEach-Object { @{ id = $_.id; conversionRate = $_.conversionRate * 1.01 } } | Set-HubSpotExchangeRate
```

## PARAMETERS

### -ExchangeRateId
The exchange rate's ID

```yaml
Type: System.String
Parameter Sets: Single
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ConversionRate
How much of the company currency one unit of the currency is worth

```yaml
Type: System.Double
Parameter Sets: Single
Aliases:

Required: True
Position: 2
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -EffectiveAt
When the rate takes effect

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Whole updates, each with id, conversionRate and optionally effectiveAt

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. The exchange rate, or the batch's results.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/update-exchange-rate](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/update-exchange-rate)

