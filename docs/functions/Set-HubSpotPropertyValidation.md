---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPropertyValidation
schema: 2.0.0
---

# Set-HubSpotPropertyValidation

## SYNOPSIS
Sets a validation rule on a CRM property

## SYNTAX

```
Set-HubSpotPropertyValidation [-ObjectTypeId] <String> [-Name] <String> [-RuleType] <String>
 [-RuleArguments] <String[]> [-ApplyNormalization] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Creates or replaces one validation rule of a property, e.g a maximum length or a regular expression.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name favourite_colour -RuleType MAX_LENGTH -RuleArguments 20
```

### EXAMPLE 2
```powershell
Set-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name customer_ref -RuleType REGEX -RuleArguments '^C\d{6}$'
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
The property name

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

### -RuleType
The rule type

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RuleArguments
The rule's arguments, e.g 20 for MAX_LENGTH

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ApplyNormalization
Normalizes values (e.g trims whitespace) before validating them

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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide)

