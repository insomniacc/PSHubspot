---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotExchangeRate
schema: 2.0.0
---

# New-HubSpotExchangeRate

## SYNOPSIS
Adds an exchange rate

## SYNTAX

### Single (Default)
```
New-HubSpotExchangeRate [-FromCurrencyCode] <String> [-ConversionRate] <Double> [-EffectiveAt <DateTime>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotExchangeRate -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Adds a rate converting a currency into the company currency, which also adds the currency to the account.
A rate with a later -EffectiveAt replaces the current one from then.
Several rates can be piped in with -InputObject, they are added in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotExchangeRate -FromCurrencyCode EUR -ConversionRate 0.86
```

### EXAMPLE 2
```powershell
@{ fromCurrencyCode = 'EUR'; conversionRate = 0.86 }, @{ fromCurrencyCode = 'USD'; conversionRate = 0.79 } | New-HubSpotExchangeRate
```

## PARAMETERS

### -FromCurrencyCode
The ISO 4217 code of the currency converted into the company currency

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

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
When the rate takes effect, by default now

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
Whole rates, each with fromCurrencyCode, conversionRate and optionally effectiveAt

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

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-exchange-rate](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-exchange-rate)

