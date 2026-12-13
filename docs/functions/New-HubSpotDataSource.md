---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotDataSource
schema: 2.0.0
---

# New-HubSpotDataSource

## SYNOPSIS
Creates a Data Studio data source

## SYNTAX

### Json (Default)
```
New-HubSpotDataSource -Name <String> -Column <IDictionary> [-RecordId <String>] [-Data <Object[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### File
```
New-HubSpotDataSource -File <FileInfo> [-Name <String>] -Column <IDictionary> [-HeaderRow <Int32>]
 [-SheetIndex <Int32>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a data source from a file (CSV, TSV, XLS or XLSX, up to 512 MB) or from records (up to 100,000, add more with Add-HubSpotDataSourceRecord).
Column types are STRING, BOOL, DATETIME, DATE, INTEGER or DECIMAL.
Records must be flat: no nested objects or arrays.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotDataSource -File (Get-Item .\sales.csv) -Column ([ordered]@{ region = 'STRING'; amount = 'DECIMAL' })
```

### EXAMPLE 2
```powershell
New-HubSpotDataSource -Name 'Signups' -Column ([ordered]@{ id = 'INTEGER'; signup_date = 'DATE' }) -RecordId id -Data @{ id = 1; signup_date = '2026-01-01' }
```

## PARAMETERS

### -File
The file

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

### -Name
The data source's name, unique in the account, by default the file's name

```yaml
Type: System.String
Parameter Sets: Json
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

### -Column
The column types by column name, e.g \[ordered\]@{ id = 'INTEGER'; name = 'STRING' }

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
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
The STRING or INTEGER column that identifies records: pushed records with the same value update them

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
The records, as hashtables or objects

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

PSCustomObject. datasourceId, datasourceName, previewLink and createdAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/create-datasource](https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/create-datasource)

