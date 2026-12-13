---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Import-HubSpotFile
schema: 2.0.0
---

# Import-HubSpotFile

## SYNOPSIS
Imports a file into the file manager from a URL

## SYNTAX

### FolderPath (Default)
```
Import-HubSpotFile [-Url] <String> -FolderPath <String> [-Name <String>] [-Access <String>]
 [-DuplicateValidationStrategy <String>] [-DuplicateValidationScope <String>] [-Overwrite]
 [-Options <Hashtable>] [-Wait] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### FolderId
```
Import-HubSpotFile [-Url] <String> -FolderId <String> [-Name <String>] [-Access <String>]
 [-DuplicateValidationStrategy <String>] [-DuplicateValidationScope <String>] [-Overwrite]
 [-Options <Hashtable>] [-Wait] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Starts HubSpot downloading the file at a URL into a folder, given by ID or path.
Returns the import task, or with -Wait its result.
Files are private unless -Access says otherwise.

## EXAMPLES

### EXAMPLE 1
```powershell
Import-HubSpotFile -Url 'https://www.example.com/logo.png' -FolderPath /images -Access PUBLIC_NOT_INDEXABLE -Wait
```

### EXAMPLE 2
```powershell
Import-HubSpotFile -Url 'https://www.example.com/report.pdf' -FolderId 537541106935 -Name 'report-2026' -DuplicateValidationStrategy RETURN_EXISTING
```

## PARAMETERS

### -Url
The URL to download the file from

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

### -FolderId
The ID of the folder to import into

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
The path of the folder to import into, e.g /images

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
The file's name in HubSpot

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

### -DuplicateValidationStrategy
What to do when the same file is already in the file manager

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: NONE
Accept pipeline input: False
Accept wildcard characters: False
```

### -DuplicateValidationScope
Where to look for the same file

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: ENTIRE_PORTAL
Accept pipeline input: False
Accept wildcard characters: False
```

### -Overwrite
Replaces a file with the same name in the folder

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Options
Other import settings, e.g @{ ttl = 'P3M' }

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

### -Wait
Waits for the import to finish

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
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

PSCustomObject. The task (id), or with -Wait the task's status and result (the new file).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

