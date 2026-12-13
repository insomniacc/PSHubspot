---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotFileImport
schema: 2.0.0
---

# Get-HubSpotFileImport

## SYNOPSIS
Retrieves the status of a file import from a URL

## SYNTAX

```
Get-HubSpotFileImport [-TaskId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the status of an Import-HubSpotFile task, and once it is complete the new file.

## EXAMPLES

### EXAMPLE 1
```powershell
Import-HubSpotFile -Url 'https://www.example.com/logo.png' -FolderPath /images | Get-HubSpotFileImport
```

## PARAMETERS

### -TaskId
The import task's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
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

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

PSCustomObject. status, result (the file), startedAt, completedAt and any errors.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

