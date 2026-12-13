---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotCommunication
schema: 2.0.0
---

# Set-HubSpotCommunication

## SYNOPSIS
Updates a record in HubSpot communications (SMS, WhatsApp and LinkedIn messages)

## SYNTAX

```
Set-HubSpotCommunication [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] -Id <String>
 -Properties <IDictionary> [-IdProperty <String>] [<CommonParameters>]
```

## DESCRIPTION
Updates the given properties of a record, found by ID or by a unique property with -IdProperty.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotCommunication -Id 123 -Properties @{ hs_communication_body = 'Example' }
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

### -Id
The record ID, or the value of the -IdProperty property

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
A unique property to find the record by instead of its ID, e.g email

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
The property values to set, e.g @{ jobtitle = 'Engineer' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: True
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
Uses Set-HubSpotObject as a template function, with -ObjectType communications.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide)

