---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSubscriptionType
schema: 2.0.0
---

# Get-HubSpotSubscriptionType

## SYNOPSIS
Retrieves the account's email subscription types

## SYNTAX

```
Get-HubSpotSubscriptionType [-IncludeTranslations] [[-BusinessUnitId] <Int64>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the subscription types contacts can subscribe to or unsubscribe from (e.g Marketing Information), with their IDs for Set-HubSpotSubscriptionStatus.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSubscriptionType | Where-Object isActive
```

## PARAMETERS

### -IncludeTranslations
Includes the subscription types' translations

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

### -BusinessUnitId
Returns the subscription types of this business unit (Business Units add-on)

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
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

PSCustomObject. Subscription types with id, name, description, purpose, communicationMethod, isActive, isDefault and isInternal.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/definitions/get-subscription-definitions](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/definitions/get-subscription-definitions)

