---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPropertyValidation
schema: 2.0.0
---

# Get-HubSpotPropertyValidation

## SYNOPSIS
Retrieves the validation rules of CRM properties

## SYNTAX

```
Get-HubSpotPropertyValidation [-ObjectTypeId] <String> [[-Name] <String>] [[-RuleType] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the validation rules of every property of an object type, of one property, or one rule of a property.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPropertyValidation -ObjectTypeId 0-1
```

### EXAMPLE 2
```powershell
Get-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name phone -RuleType MAX_LENGTH
```

## PARAMETERS

### -ObjectTypeId
The object type ID, e.g 0-1 for contacts

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The property name, by default the rules of all properties are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -RuleType
With -Name, returns only this rule

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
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

PSCustomObject. ruleType and ruleArguments (for an object type, the rules of each property).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide)

