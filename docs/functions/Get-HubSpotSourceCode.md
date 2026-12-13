---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSourceCode
schema: 2.0.0
---

# Get-HubSpotSourceCode

## SYNOPSIS
Downloads a file from the CMS developer file system

## SYNTAX

### Content (Default)
```
Get-HubSpotSourceCode [-Path] <String> [-Environment <String>] [-OutFile <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Metadata
```
Get-HubSpotSourceCode [-Path] <String> [-Environment <String>] [-Metadata] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the contents of a template, module, theme or other file in the developer file system, or with -OutFile saves it.
-Metadata returns the file's or folder's metadata instead (a folder's lists its children; @root is the top folder).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSourceCode -Path 'my-theme/css/main.css'
```

### EXAMPLE 2
```powershell
Get-HubSpotSourceCode -Path '@root' -Metadata
```

## PARAMETERS

### -Path
The file's path in the developer file system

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

### -Environment
The file system's environment

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: Published
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutFile
Saves the file here instead of returning its contents

```yaml
Type: System.String
Parameter Sets: Content
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Metadata
Returns the file's or folder's metadata

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Metadata
Aliases:

Required: True
Position: Named
Default value: False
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

System.String, System.IO.FileInfo with -OutFile, or PSCustomObject with -Metadata (id, name, folder, children, hash, updatedAt).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide)

