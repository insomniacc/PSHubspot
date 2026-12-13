---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotListFolder
schema: 2.0.0
---

# Get-HubSpotListFolder

## SYNOPSIS
Retrieves list folders

## SYNTAX

```
Get-HubSpotListFolder [[-FolderId] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a folder with its lists (childLists) and subfolders (childNodes), by default the root folder with every folder below it.

## EXAMPLES

### EXAMPLE 1
```powershell
(Get-HubSpotListFolder).childNodes | Select-Object id, name
```

### EXAMPLE 2
```powershell
Get-HubSpotListFolder -FolderId 3
```

## PARAMETERS

### -FolderId
The folder's ID, by default the root folder (0)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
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

PSCustomObject. The folder.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

