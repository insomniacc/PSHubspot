---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotTaxRate
schema: 2.0.0
---

# Get-HubSpotTaxRate

## SYNOPSIS
Retrieves tax rates

## SYNTAX

### List (Default)
```
Get-HubSpotTaxRate [-Active] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotTaxRate -TaxRateGroupId <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's tax rate groups (set up in HubSpot's tax settings), or one tax rate group.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotTaxRate -Active
```

## PARAMETERS

### -TaxRateGroupId
The tax rate group's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Active
Only returns active tax rates

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: False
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

PSCustomObject. Tax rate groups.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/tax-rates/get-tax-rates](https://developers.hubspot.com/docs/api-reference/latest/account/settings/tax-rates/get-tax-rates)

