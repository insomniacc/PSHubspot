---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotProperty
schema: 2.0.0
---

# Set-HubSpotProperty

## SYNOPSIS
Updates a property definition of a CRM object type

## SYNTAX

```
Set-HubSpotProperty [-ObjectType] <String> [-Name] <String> [[-Label] <String>] [[-Description] <String>]
 [[-GroupName] <String>] [[-Options] <Object[]>] [[-Settings] <Hashtable>] [[-AppId] <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Updates the label, description, group, options or any other setting of a property.
Only the given settings change.
-Options replaces all the options of an enumeration property.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotProperty -ObjectType contacts -Name favourite_colour -Label 'Favourite color'
```

### EXAMPLE 2
```powershell
Set-HubSpotProperty -ObjectType contacts -Name favourite_colour -Options @{ label = 'Red'; value = 'red' }, @{ label = 'Green'; value = 'green' }
```

## PARAMETERS

### -ObjectType
The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)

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

### -Label
The label shown in HubSpot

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

### -Description
The property description

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GroupName
The property group to move the property to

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

### -Options
Replaces the options of an enumeration property, e.g @{ label = 'Red'; value = 'red' }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Settings
Any other settings to change, e.g @{ hidden = $true }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AppId
A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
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

PSCustomObject. The updated property definition.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide)

