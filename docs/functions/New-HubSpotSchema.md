---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotSchema
schema: 2.0.0
---

# New-HubSpotSchema

## SYNOPSIS
Creates a custom object

## SYNTAX

```
New-HubSpotSchema [-Name] <String> [-SingularLabel] <String> [-PluralLabel] <String> [-Properties] <Object[]>
 [[-PrimaryDisplayProperty] <String>] [[-SecondaryDisplayProperties] <String[]>]
 [[-RequiredProperties] <String[]>] [[-SearchableProperties] <String[]>] [[-AssociatedObjects] <String[]>]
 [[-Description] <String>] [-AllowsSensitiveProperties] [-AllowSameObjectAssociation]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Defines a custom object type with its properties.
The new objectTypeId (e.g 2-123456) is then used as -ObjectType with the *-HubSpotObject commands.

## EXAMPLES

### EXAMPLE 1
```powershell
$Properties = @{ name = 'vin'; label = 'VIN'; type = 'string'; fieldType = 'text'; hasUniqueValue = $true }, @{ name = 'model'; label = 'Model'; type = 'string'; fieldType = 'text' }
New-HubSpotSchema -Name cars -SingularLabel Car -PluralLabel Cars -Properties $Properties -PrimaryDisplayProperty model -RequiredProperties vin -AssociatedObjects CONTACT
```

## PARAMETERS

### -Name
The object's internal name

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

### -SingularLabel
The label for one record, e.g Car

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

### -PluralLabel
The label for many records, e.g Cars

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

### -Properties
Property definitions, each with name, label, type and fieldType (see New-HubSpotProperty)

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PrimaryDisplayProperty
The property shown as the record's name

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

### -SecondaryDisplayProperties
Properties shown under the record's name

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -RequiredProperties
Properties that must have a value when a record is created

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -SearchableProperties
Properties searched by text searches

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssociatedObjects
Object types the object can be associated with, e.g CONTACT, COMPANY or an object type ID

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
The object's description

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AllowsSensitiveProperties
Allows sensitive data properties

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

### -AllowSameObjectAssociation
Allows records of this object to be associated with each other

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

PSCustomObject. The new schema.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide)

