---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotObject
schema: 2.0.0
---

# Remove-HubSpotObject

## SYNOPSIS
Archives (deletes) a CRM record of any object type

## SYNTAX

### Archive (Default)
```
Remove-HubSpotObject -ObjectType <String> -Id <String> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### GDPR
```
Remove-HubSpotObject -ObjectType <String> -Id <String> [-GDPR] [-IdProperty <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Moves a record to the recycle bin, it can be restored in HubSpot for 90 days.
-GDPR permanently deletes the record instead, and for contacts also blocks its email address from being recreated.
Object specific commands (e.g Remove-HubSpotContact) use this as a template function.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotObject -ObjectType contacts -Id 51
```

### EXAMPLE 2
```powershell
Get-HubSpotContact -Id 'maria@example.com' -IdProperty email | Remove-HubSpotContact -Confirm:$false
```

### EXAMPLE 3
```powershell
Remove-HubSpotObject -ObjectType contacts -Id 'maria@example.com' -IdProperty email -GDPR
Permanently deletes a contact for a GDPR request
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

### -Id
The record ID, or with -GDPR the value of the -IdProperty property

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

### -GDPR
Permanently deletes the record (GDPR delete) instead of archiving it

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: GDPR
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -IdProperty
With -GDPR, a unique property to find the record by instead of its ID, e.g email

```yaml
Type: System.String
Parameter Sets: GDPR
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm)

