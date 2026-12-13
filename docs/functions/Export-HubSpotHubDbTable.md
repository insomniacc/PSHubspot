---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Export-HubSpotHubDbTable
schema: 2.0.0
---

# Export-HubSpotHubDbTable

## SYNOPSIS
Exports a HubDB table to a file

## SYNTAX

```
Export-HubSpotHubDbTable [-Table] <String> [-Path] <String> [-Format <String>] [-Draft]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Saves a HubDB table's rows to a CSV, XLSX or XLS file.
-Draft exports the draft instead of the published table.

## EXAMPLES

### EXAMPLE 1
```powershell
Export-HubSpotHubDbTable -Table products -Path ./products.csv
```

## PARAMETERS

### -Table
The table's ID or name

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

### -Path
The file to write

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

### -Format
The file's format

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: CSV
Accept pipeline input: False
Accept wildcard characters: False
```

### -Draft
Exports the draft table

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

System.IO.FileInfo. The file.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide)

