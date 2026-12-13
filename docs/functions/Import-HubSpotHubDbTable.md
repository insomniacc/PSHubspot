---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Import-HubSpotHubDbTable
schema: 2.0.0
---

# Import-HubSpotHubDbTable

## SYNOPSIS
Imports rows into a HubDB table's draft

## SYNTAX

```
Import-HubSpotHubDbTable [-Table] <String> [-Path] <String> -ColumnMapping <Hashtable> [-SkipRows <Int32>]
 [-Separator <String>] [-IdSourceColumn <Int32>] [-ResetTable] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Imports a CSV or Excel file's rows into a HubDB table's draft; publish them with Publish-HubSpotHubDbTable.
-ColumnMapping maps the file's column numbers (from 1) to the table's column names.

## EXAMPLES

### EXAMPLE 1
```powershell
Import-HubSpotHubDbTable -Table products -Path ./products.csv -ColumnMapping @{ 1 = 'title'; 2 = 'price' } -SkipRows 1
```

## PARAMETERS

### -Table
The table's ID or name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
The file to import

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

### -ColumnMapping
The file's column numbers (from 1) and the table columns they go into

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipRows
The number of rows to skip at the start of the file, e.g 1 for a header

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Separator
The separator between columns in a CSV file

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: ,
Accept pipeline input: False
Accept wildcard characters: False
```

### -IdSourceColumn
The file's column with row IDs (hs_id), to update existing rows instead of adding them

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -ResetTable
Deletes the table's rows before importing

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

PSCustomObject. rowsImported, duplicateRows, rowLimitExceeded and errors.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide)

