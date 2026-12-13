---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotSchemaAssociation
schema: 2.0.0
---

# Remove-HubSpotSchemaAssociation

## SYNOPSIS
Removes an association definition from a custom object

## SYNTAX

```
Remove-HubSpotSchemaAssociation [-ObjectType] <String> [-AssociationId] <String> [[-AppId] <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Deletes an association definition, so records of the two object types can no longer be associated through it.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotSchemaAssociation -ObjectType 2-123456 -AssociationId 123
```

## PARAMETERS

### -ObjectType
The object type ID (e.g 2-123456) or fully qualified name of the custom object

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

### -AssociationId
The association definition ID, from Get-HubSpotSchema -IncludeAssociations or New-HubSpotSchemaAssociation

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -AppId
A media bridge app's ID: the object type is one of the app's media objects (uses the developer API key, see Set-HubSpotAuth)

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

