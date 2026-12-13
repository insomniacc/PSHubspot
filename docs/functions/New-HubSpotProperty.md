---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotProperty
schema: 2.0.0
---

# New-HubSpotProperty

## SYNOPSIS
Creates a custom property on a CRM object type

## SYNTAX

### Single (Default)
```
New-HubSpotProperty -ObjectType <String> -Name <String> -Label <String> -Type <String> -FieldType <String>
 -GroupName <String> [-Options <Object[]>] [-Description <String>] [-Settings <Hashtable>] [-AppId <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotProperty -ObjectType <String> -Definition <Hashtable[]> [-AppId <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates one property from the parameters, or many in one batch call from -Definition.
Valid -Type and -FieldType pairs: string with text, textarea, phonenumber, html or file; number with number or calculation_equation; enumeration with select, radio, checkbox or booleancheckbox; bool with booleancheckbox; date or datetime with date.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotProperty -ObjectType contacts -Name 'favourite_colour' -Label 'Favourite colour' -Type enumeration -FieldType select -GroupName contactinformation -Options @{ label = 'Red'; value = 'red' }, @{ label = 'Blue'; value = 'blue' }
```

### EXAMPLE 2
```powershell
New-HubSpotProperty -ObjectType deals -Name 'contract_ref' -Label 'Contract reference' -Type string -FieldType text -GroupName dealinformation -Settings @{ hasUniqueValue = $true }
Creates a unique property, which can then be used with -IdProperty
```

### EXAMPLE 3
```powershell
@{ name = 'p1'; label = 'P1'; type = 'string'; fieldType = 'text'; groupName = 'contactinformation' }, @{ name = 'p2'; label = 'P2'; type = 'number'; fieldType = 'number'; groupName = 'contactinformation' } | New-HubSpotProperty -ObjectType contacts
Creates properties in one batch call
```

## PARAMETERS

### -ObjectType
The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The internal name, lower case letters, numbers and underscores

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Label
The label shown in HubSpot

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
The data type

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FieldType
How the property is shown and edited in HubSpot

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GroupName
The property group, see Get-HubSpotPropertyGroup

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Options
Options for enumeration properties, e.g @{ label = 'Red'; value = 'red' }

```yaml
Type: System.Object[]
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
The property description

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Settings
Any other settings of the property, e.g @{ hasUniqueValue = $true; formField = $true }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Definition
Property definitions to create in one batch, each with name, label, type, fieldType and groupName

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -AppId
A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

PSCustomObject. The new property definitions.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide)

