---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotPostalMail
schema: 2.0.0
---

# New-HubSpotPostalMail

## SYNOPSIS
Creates a record in HubSpot postal mail engagements

## SYNTAX

```
New-HubSpotPostalMail [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] -Properties <IDictionary>
 [-Associations <Object[]>] [<CommonParameters>]
```

## DESCRIPTION
Creates a record with the given properties, optionally associated with other records.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotPostalMail -Properties @{ hs_postal_mail_body = 'Example' }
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
Uses New-HubSpotObject as a template function, with -ObjectType postal_mail.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide)

