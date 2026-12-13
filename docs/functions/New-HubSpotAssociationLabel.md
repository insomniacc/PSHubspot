---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotAssociationLabel
schema: 2.0.0
---

# New-HubSpotAssociationLabel

## SYNOPSIS
Creates a custom association label between two object types

## SYNTAX

```
New-HubSpotAssociationLabel [-ObjectType] <String> [-ToObjectType] <String> [-Name] <String> [-Label] <String>
 [[-InverseLabel] <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a USER_DEFINED association type.
With -InverseLabel the label differs by direction (e.g Manager / Employee), otherwise it is the same both ways.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -Name 'decision_maker' -Label 'Decision maker'
```

### EXAMPLE 2
```powershell
New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType contacts -Name 'manager' -Label 'Manager' -InverseLabel 'Employee'
```

## PARAMETERS

### -ObjectType
The object type the associations are from, e.g contacts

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

### -ToObjectType
The object type the associations are to, e.g companies

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The internal name of the label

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

### -Label
The label shown in HubSpot

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InverseLabel
The label for the other direction, for a paired label

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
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

PSCustomObject. The association types created (one per direction for a paired label).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide)

