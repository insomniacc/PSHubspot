---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotProperty
schema: 2.0.0
---

# Get-HubSpotProperty

## SYNOPSIS
Retrieves the property definitions of a CRM object type

## SYNTAX

```
Get-HubSpotProperty [-ObjectType] <String> [[-Name] <String[]>] [-Archived] [[-DataSensitivity] <String>]
 [[-Locale] <String>] [[-AppId] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns every property of the object type, or the named properties (read in one batch call).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotProperty -ObjectType contacts | Select-Object name, label, type
```

### EXAMPLE 2
```powershell
Get-HubSpotProperty -ObjectType deals -Name dealstage, amount
```

### EXAMPLE 3
```powershell
Get-HubSpotProperty -ObjectType contacts -Archived
Returns archived (deleted) properties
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
Property names to return, by default all properties are returned

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Archived
Returns archived properties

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

### -DataSensitivity
Returns properties with this data sensitivity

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

### -Locale
The language of labels, e.g fr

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

### -AppId
A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition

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

PSCustomObject. The property definitions (name, label, type, fieldType, groupName, options...).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide)

