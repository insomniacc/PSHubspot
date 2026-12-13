---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Add-HubSpotCurrency
schema: 2.0.0
---

# Add-HubSpotCurrency

## SYNOPSIS
Adds a currency that uses HubSpot's central exchange rates

## SYNTAX

```
Add-HubSpotCurrency [-CurrencyCode] <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Adds a currency to the account, converted with HubSpot's central exchange rates instead of rates you maintain.
Central exchange rates must be on (Get-HubSpotCurrency -Type CentralRates).
To add a currency with your own rate, use New-HubSpotExchangeRate.

## EXAMPLES

### EXAMPLE 1
```powershell
Add-HubSpotCurrency -CurrencyCode EUR
```

## PARAMETERS

### -CurrencyCode
The ISO 4217 currency code

```yaml
Type: System.String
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

PSCustomObject. The currency's exchange rate.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/central-fx-rates/create-multicurrency](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/central-fx-rates/create-multicurrency)

