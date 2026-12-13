---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotObject
schema: 2.0.0
---

# New-HubSpotObject

## SYNOPSIS
Creates a CRM record of any object type

## SYNTAX

```
New-HubSpotObject [-ObjectType] <String> [-Properties] <IDictionary> [[-Associations] <Object[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a record with the given properties, optionally associated with other records.
Use Invoke-HubSpotObjectBatch to create many records in fewer calls.
Object specific commands (e.g New-HubSpotContact) use this as a template function.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotObject -ObjectType contacts -Properties @{ email = 'maria@example.com'; firstname = 'Maria' }
```

### EXAMPLE 2
```powershell
New-HubSpotObject -ObjectType notes -Properties @{ hs_note_body = 'Called'; hs_timestamp = (Get-Date).ToString('o') } -Associations @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 202 }) }
Creates a note associated with contact 51 (association type 202 is note to contact)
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

### -Properties
The record's property values, e.g @{ email = 'maria@example.com' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Associations
Records to associate with, e.g @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 202 }) }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. The new record.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm)

