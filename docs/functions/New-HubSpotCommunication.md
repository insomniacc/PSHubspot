---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCommunication
schema: 2.0.0
---

# New-HubSpotCommunication

## SYNOPSIS
Creates a record in HubSpot communications (SMS, WhatsApp and LinkedIn messages)

## SYNTAX

```
New-HubSpotCommunication [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] -Properties <IDictionary>
 [-Associations <Object[]>] [<CommonParameters>]
```

## DESCRIPTION
Creates a record with the given properties, optionally associated with other records.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotCommunication -Properties @{ hs_communication_body = 'Example' }
```

## PARAMETERS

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

### -Associations
Records to associate with, e.g @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 202 }) }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

### -Properties
The record's property values, e.g @{ email = 'maria@example.com' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES
Uses New-HubSpotObject as a template function, with -ObjectType communications.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide)

