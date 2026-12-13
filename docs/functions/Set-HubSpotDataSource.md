---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotDataSource
schema: 2.0.0
---

# Set-HubSpotDataSource

## SYNOPSIS
Renames or replaces a Data Studio data source

## SYNTAX

### Rename (Default)
```
Set-HubSpotDataSource [-Id] <String> -Name <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### File
```
Set-HubSpotDataSource [-Id] <String> [-Name <String>] -File <FileInfo> [-Column <IDictionary>]
 [-HeaderRow <Int32>] [-SheetIndex <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Json
```
Set-HubSpotDataSource [-Id] <String> -Name <String> -Column <IDictionary> [-RecordId <String>]
 [-Data <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Renames a data source, uploads a new file to a file data source, or changes the columns and loads records of a JSON data source.
New columns must include every column in use: columns left out are dropped.
Records given with -Data replace all of a JSON data source's records; to add or update records by ID, use Add-HubSpotDataSourceRecord.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotDataSource -Id 145431997 -Name 'Signups 2026'
```

### EXAMPLE 2
```powershell
Set-HubSpotDataSource -Id 145431998 -File (Get-Item .\sales.csv)
```

### EXAMPLE 3
```powershell
Set-HubSpotDataSource -Id 145431997 -Name 'Signups' -Column ([ordered]@{ id = 'INTEGER'; signup_date = 'DATE'; country = 'STRING' }) -RecordId id -Data @{ id = 3; signup_date = '2026-01-04'; country = 'UK' }
```

## PARAMETERS

### -Id
The data source ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: datasourceId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The data source's name, HubSpot requires it when changing a JSON data source

```yaml
Type: System.String
Parameter Sets: Rename, Json
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.String
Parameter Sets: File
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -File
The new file

```yaml
Type: System.IO.FileInfo
Parameter Sets: File
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Column
The column types by column name, e.g \[ordered\]@{ id = 'INTEGER'; name = 'STRING' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: File
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.Collections.IDictionary
Parameter Sets: Json
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HeaderRow
The row of the column headers, from 1

```yaml
Type: System.Int32
Parameter Sets: File
Aliases:

Required: False
Position: Named
Default value: 1
Accept pipeline input: False
Accept wildcard characters: False
```

### -SheetIndex
The sheet of an XLS or XLSX file, from 0

```yaml
Type: System.Int32
Parameter Sets: File
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -RecordId
The STRING or INTEGER column that identifies records

```yaml
Type: System.String
Parameter Sets: Json
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Data
Records to load

```yaml
Type: System.Object[]
Parameter Sets: Json
Aliases:

Required: False
Position: Named
Default value: @()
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

PSCustomObject. datasourceId, datasourceName, previewLink, createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/update-datasource](https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/update-datasource)

