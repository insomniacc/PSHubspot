---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotSchema
schema: 2.0.0
---

# Remove-HubSpotSchema

## SYNOPSIS
Deletes a custom object

## SYNTAX

```
Remove-HubSpotSchema [-ObjectType] <String> [-Purge] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Archives a custom object that has no records left.
-Purge permanently deletes an archived custom object, so its name can be used again.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotSchema -ObjectType 2-123456
```

### EXAMPLE 2
```powershell
Remove-HubSpotSchema -ObjectType 2-123456 -Purge
Permanently deletes the archived custom object
```

## PARAMETERS

### -ObjectType
The object type ID (e.g 2-123456) or fully qualified name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: objectTypeId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Purge
Permanently deletes an already archived custom object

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

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide)

