---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotFile
schema: 2.0.0
---

# Set-HubSpotFile

## SYNOPSIS
Updates a file in the file manager

## SYNTAX

### Properties (Default)
```
Set-HubSpotFile [-Id] <String> [-Name <String>] [-FolderId <String>] [-FolderPath <String>] [-Access <String>]
 [-IsUsableInContent <Boolean>] [-ExpiresAt <DateTime>] [-ClearExpires] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Content
```
Set-HubSpotFile [-Id] <String> [-Access <String>] -File <FileInfo> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Renames or moves a file, or changes its access, expiry or whether it can be used in content.
Only the given settings change.
-File replaces the file's content, keeping its ID and URL.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotFile -Id 537536055520 -Name 'logo-2027' -FolderPath /images/archive
```

### EXAMPLE 2
```powershell
Set-HubSpotFile -Id 537536055520 -File ./logo.png
Replaces the file's content
```

### EXAMPLE 3
```powershell
Get-HubSpotFile -FolderId 537541106935 | Set-HubSpotFile -Access PRIVATE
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

### -Name
The new name, without the extension

```yaml
Type: System.String
Parameter Sets: Properties
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FolderId
Moves the file into this folder

```yaml
Type: System.String
Parameter Sets: Properties
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FolderPath
Moves the file into the folder with this path

```yaml
Type: System.String
Parameter Sets: Properties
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
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IsUsableInContent
Whether the file can be used in content

```yaml
Type: System.Boolean
Parameter Sets: Properties
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExpiresAt
When the file expires

```yaml
Type: System.DateTime
Parameter Sets: Properties
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ClearExpires
Removes the file's expiry

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Properties
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -File
A local file to replace the content with

```yaml
Type: System.IO.FileInfo
Parameter Sets: Content
Aliases:

Required: True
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

PSCustomObject. The updated file.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

