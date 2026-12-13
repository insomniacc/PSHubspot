---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotEmailTemplateFolder
schema: 2.0.0
---

# Get-HubSpotEmailTemplateFolder

## SYNOPSIS
Retrieves sales email template folders

## SYNTAX

```
Get-HubSpotEmailTemplateFolder [[-Limit] <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the folders sales email templates are kept in.
OAuth apps only, like the other email template APIs.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotEmailTemplateFolder
```

## PARAMETERS

### -Limit
The maximum number of folders to return

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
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

PSCustomObject. Folders with id, name, createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-folders](https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-folders)

