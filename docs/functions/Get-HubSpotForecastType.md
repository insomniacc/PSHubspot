---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotForecastType
schema: 2.0.0
---

# Get-HubSpotForecastType

## SYNOPSIS
Retrieves forecast types

## SYNTAX

```
Get-HubSpotForecastType [[-ForecastTypeId] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the forecast types set up in the account's forecast settings, or one of them.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotForecastType
```

## PARAMETERS

### -ForecastTypeId
The forecast type's ID, by default all forecast types are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. The forecast type settings.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide)

