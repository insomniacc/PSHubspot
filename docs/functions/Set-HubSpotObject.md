---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotObject
schema: 2.0.0
---

# Set-HubSpotObject

## SYNOPSIS
Updates a CRM record of any object type

## SYNTAX

```
Set-HubSpotObject [-ObjectType] <String> [-Id] <String> [-Properties] <IDictionary> [[-IdProperty] <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
Properties not given are left as they are, an empty string clears a value.
Object specific commands (e.g Set-HubSpotContact) use this as a template function.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotObject -ObjectType contacts -Id 51 -Properties @{ jobtitle = 'Engineer' }
```

### EXAMPLE 2
```powershell
Get-HubSpotContact -Id 'maria@example.com' -IdProperty email | Set-HubSpotContact -Properties @{ lifecyclestage = 'customer' }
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

### -Id
The record ID, or the value of the -IdProperty property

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

### -Properties
The property values to set, e.g @{ jobtitle = 'Engineer' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IdProperty
A unique property to find the record by instead of its ID, e.g email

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

PSCustomObject. The updated record.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm)

