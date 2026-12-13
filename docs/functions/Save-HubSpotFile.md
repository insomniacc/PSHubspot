---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Save-HubSpotFile
schema: 2.0.0
---

# Save-HubSpotFile

## SYNOPSIS
Downloads a file from the file manager

## SYNTAX

```
Save-HubSpotFile [-Id] <String> [-OutFile] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Saves a file's content to a local file, including private files.

## EXAMPLES

### EXAMPLE 1
```powershell
Save-HubSpotFile -Id 537536055520 -OutFile ./logo.png
```

### EXAMPLE 2
```powershell
Get-HubSpotFile -FolderId 537541106935 | ForEach-Object { Save-HubSpotFile -Id $_.id -OutFile "./backup/$($_.name).$($_.extension)" }
```

## PARAMETERS

### -Id
The file ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -OutFile
The local path to save the file to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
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

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

