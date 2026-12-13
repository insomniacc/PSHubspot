---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotExchangeRate
schema: 2.0.0
---

# Get-HubSpotExchangeRate

## SYNOPSIS
Retrieves exchange rates

## SYNTAX

### List (Default)
```
Get-HubSpotExchangeRate [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotExchangeRate -ExchangeRateId <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Current
```
Get-HubSpotExchangeRate [-Current] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Pair
```
Get-HubSpotExchangeRate -FromCurrencyCode <String> -ToCurrencyCode <String> [-Limit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's exchange rates, including past rates, optionally for one currency pair (-FromCurrencyCode with -ToCurrencyCode).
-Current returns only the rates in use now, -ExchangeRateId specific rates (several are read in one batch call).
With central exchange rates on, HubSpot's own rates are listed too (their IDs start with HID).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotExchangeRate -Current
```

### EXAMPLE 2
```powershell
Get-HubSpotExchangeRate -FromCurrencyCode EUR -ToCurrencyCode GBP
```

## PARAMETERS

### -ExchangeRateId
The exchange rates' IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Current
Only returns the rates in use now

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Current
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -FromCurrencyCode
Only returns rates from this currency, with -ToCurrencyCode

```yaml
Type: System.String
Parameter Sets: Pair
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ToCurrencyCode
Only returns rates to this currency, with -FromCurrencyCode

```yaml
Type: System.String
Parameter Sets: Pair
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of rates to return

```yaml
Type: System.Int32
Parameter Sets: List, Pair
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

PSCustomObject. Exchange rates with id, fromCurrencyCode, toCurrencyCode, conversionRate, effectiveAt and visibleInUI.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide)

