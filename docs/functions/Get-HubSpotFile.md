---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotFile
schema: 2.0.0
---

# Get-HubSpotFile

## SYNOPSIS
Retrieves files from the file manager

## SYNTAX

### Search (Default)
```
Get-HubSpotFile [-Name <String>] [-FolderId <String[]>] [-Extension <String>] [-Type <String>]
 [-CreatedAfter <DateTime>] [-UpdatedAfter <DateTime>] [-Filter <Hashtable>] [-Sort <String[]>]
 [-Limit <Int32>] [-Property <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotFile [-Id] <String[]> [-Property <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Path
```
Get-HubSpotFile -Path <String> [-Property <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns files by ID or by path, or searches the file manager by name, folder, extension, type or any other search filter.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotFile -Id 537536055520
```

### EXAMPLE 2
```powershell
Get-HubSpotFile -Path '/images/logo.png'
```

### EXAMPLE 3
```powershell
Get-HubSpotFile -FolderId 537541106935 -Extension png -Sort -size
```

### EXAMPLE 4
```powershell
Get-HubSpotFile -Filter @{ sizeGte = 1MB; isUsableInContent = $true }
Files of at least 1 MB that can be used in content
```

## PARAMETERS

### -Id
The file IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Path
The file's path in the file manager, e.g /images/logo.png

```yaml
Type: System.String
Parameter Sets: Path
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
Files with this name, without the extension

```yaml
Type: System.String
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FolderId
Files in these folders

```yaml
Type: System.String[]
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Extension
Files with this extension, e.g png

```yaml
Type: System.String
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
Files of this type

```yaml
Type: System.String
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CreatedAfter
Files created after this time

```yaml
Type: System.DateTime
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UpdatedAfter
Files updated after this time

```yaml
Type: System.DateTime
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
Other search filters, e.g @{ sizeGte = 1MB; allowsAnonymousAccess = $false }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Properties to sort by, e.g -size for descending order

```yaml
Type: System.String[]
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of files to return

```yaml
Type: System.Int32
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
The properties to return, by default all

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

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

PSCustomObject. id, name, path, parentFolderId, size, type, extension, access, url and the other file properties.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

