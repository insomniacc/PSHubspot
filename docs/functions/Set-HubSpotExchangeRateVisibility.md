---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotExchangeRateVisibility
schema: 2.0.0
---

# Set-HubSpotExchangeRateVisibility

## SYNOPSIS
Shows or hides a currency pair in HubSpot

## SYNTAX

```
Set-HubSpotExchangeRateVisibility [-FromCurrencyCode] <String> [-ToCurrencyCode] <String> [-Visible] <Boolean>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets whether a currency pair's exchange rates are shown in HubSpot's currency settings.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotExchangeRateVisibility -FromCurrencyCode EUR -ToCurrencyCode GBP -Visible $false
```

## PARAMETERS

### -FromCurrencyCode
The ISO 4217 code of the currency converted from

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

### -ToCurrencyCode
The ISO 4217 code of the currency converted to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Visible
Whether the pair is shown

```yaml
Type: System.Boolean
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-update-visibility](https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-update-visibility)

