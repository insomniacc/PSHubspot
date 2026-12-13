---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotEmailTemplate
schema: 2.0.0
---

# Get-HubSpotEmailTemplate

## SYNOPSIS
Retrieves sales email templates

## SYNTAX

### List (Default)
```
Get-HubSpotEmailTemplate [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotEmailTemplate [-TemplateId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the sales email templates (used in sequences and one to one emails) or returns one by ID.
These APIs need user-level access: OAuth apps only, private apps and service keys are refused.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotEmailTemplate | Where-Object name -like '*follow up*'
```

## PARAMETERS

### -TemplateId
The template's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Limit
The maximum number of templates to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. Templates with id, name, subject, body, folderId, ownerId, createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-email-templates](https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-email-templates)

