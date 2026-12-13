---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCurrency
schema: 2.0.0
---

# Get-HubSpotCurrency

## SYNOPSIS
Retrieves currency codes, the company currency or central exchange rate settings

## SYNTAX

```
Get-HubSpotCurrency [[-Type] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the currency codes HubSpot supports (Supported), the account's company currency (Company), whether central exchange rates are on (CentralRates),
or the currencies central exchange rates can't be used with (CentralUnsupported).
HubSpot answers 404 for Company until a company currency is set.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCurrency | Where-Object currencyName -like '*euro*'
```

### EXAMPLE 2
```powershell
Get-HubSpotCurrency -Type Company
```

## PARAMETERS

### -Type
What to return

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: Supported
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

PSCustomObject. Currencies with currencyCode and currencyName, the company currency, or the central exchange rate setting.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide)

