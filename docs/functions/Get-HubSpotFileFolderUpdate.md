---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotFileFolderUpdate
schema: 2.0.0
---

# Get-HubSpotFileFolderUpdate

## SYNOPSIS
Retrieves the status of a background folder update

## SYNTAX

```
Get-HubSpotFileFolderUpdate [-TaskId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the status of a Set-HubSpotFileFolder -Async task, and once it is complete the folder.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotFileFolder -Id 537541106935 -Name images-2026 -Async | Get-HubSpotFileFolderUpdate
```

## PARAMETERS

### -TaskId
The update task's ID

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

PSCustomObject. status, result (the folder), startedAt, completedAt and any errors.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

