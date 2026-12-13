---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotFile
schema: 2.0.0
---

# New-HubSpotFile

## SYNOPSIS
Uploads a file to the file manager

## SYNTAX

### FolderPath (Default)
```
New-HubSpotFile [-File] <FileInfo> -FolderPath <String> [-Name <String>] [-Access <String>]
 [-Options <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### FolderId
```
New-HubSpotFile [-File] <FileInfo> -FolderId <String> [-Name <String>] [-Access <String>]
 [-Options <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Uploads a local file into a folder, given by ID or path (created if missing).
Files are private unless -Access says otherwise.
To upload from a URL, use Import-HubSpotFile.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotFile -File ./logo.png -FolderPath /images -Access PUBLIC_NOT_INDEXABLE
```

### EXAMPLE 2
```powershell
Get-ChildItem ./invoices -Filter *.pdf | New-HubSpotFile -FolderId 537541106935
```

### EXAMPLE 3
```powershell
New-HubSpotFile -File ./logo.png -FolderPath /images -Options @{ duplicateValidationStrategy = 'RETURN_EXISTING'; duplicateValidationScope = 'EXACT_FOLDER' }
Returns the existing file instead when the folder already holds the same file
```

## PARAMETERS

### -File
The local file

```yaml
Type: System.IO.FileInfo
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -FolderId
The ID of the folder to upload into

```yaml
Type: System.String
Parameter Sets: FolderId
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FolderPath
The path of the folder to upload into, e.g /images

```yaml
Type: System.String
Parameter Sets: FolderPath
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The file's name in HubSpot, with its extension (without it the file's path has none), by default the local file's name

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

### -Access
Who can see the file and whether search engines index it

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: PRIVATE
Accept pipeline input: False
Accept wildcard characters: False
```

### -Options
Other upload options, e.g @{ overwrite = $true; ttl = 'P3M'; duplicateValidationStrategy = 'REJECT' }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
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

PSCustomObject. The new file, including its id and url.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

