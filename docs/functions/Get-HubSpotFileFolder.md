---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotFileFolder
schema: 2.0.0
---

# Get-HubSpotFileFolder

## SYNOPSIS
Retrieves folders from the file manager

## SYNTAX

### Search (Default)
```
Get-HubSpotFileFolder [-Name <String>] [-ParentFolderId <String[]>] [-Filter <Hashtable>] [-Sort <String[]>]
 [-Limit <Int32>] [-Property <String[]>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotFileFolder [-Id] <String[]> [-Property <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Path
```
Get-HubSpotFileFolder -Path <String> [-Property <String[]>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns folders by ID or by path, or searches them by name, parent folder or any other search filter.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotFileFolder -Path /images
```

### EXAMPLE 2
```powershell
Get-HubSpotFileFolder -ParentFolderId 537541106935
```

### EXAMPLE 3
```powershell
Get-HubSpotFileFolder -Filter @{ path = '/images/2026' }
```

## PARAMETERS

### -Id
The folder IDs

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
The folder's path, e.g /images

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
Folders with this name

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

### -ParentFolderId
Folders in these folders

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

### -Filter
Other search filters, e.g @{ createdAtGte = '2026-01-01T00:00:00Z' }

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
Properties to sort by, e.g -name for descending order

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
The maximum number of folders to return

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

PSCustomObject. id, name, path, parentFolderId, createdAt, updatedAt and archived.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

