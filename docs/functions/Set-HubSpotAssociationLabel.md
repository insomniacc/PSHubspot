---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotAssociationLabel
schema: 2.0.0
---

# Set-HubSpotAssociationLabel

## SYNOPSIS
Renames a custom association label

## SYNTAX

```
Set-HubSpotAssociationLabel [-ObjectType] <String> [-ToObjectType] <String> [-AssociationTypeId] <Int32>
 [-Name] <String> [-Label] <String> [[-InverseLabel] <String>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Changes the label (and the inverse label of a paired label) of a USER_DEFINED association type.
HubSpot requires the internal name the label was created with (New-HubSpotAssociationLabel -Name), the name itself cannot be changed.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId 42 -Name 'decision_maker' -Label 'Key decision maker'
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

### -AssociationTypeId
The association type ID, from Get-HubSpotAssociationLabel

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases: typeId

Required: True
Position: 3
Default value: 0
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The internal name the label was created with.
Without it HubSpot derives one from -Label and rejects the change.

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

### -Label
The new label

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InverseLabel
The new label for the other direction of a paired label

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide)

