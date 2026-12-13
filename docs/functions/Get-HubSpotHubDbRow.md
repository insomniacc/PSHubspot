---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotHubDbRow
schema: 2.0.0
---

# Get-HubSpotHubDbRow

## SYNOPSIS
Retrieves HubDB table rows

## SYNTAX

### List (Default)
```
Get-HubSpotHubDbRow [-Table] <String> [-Draft] [-Filter <Hashtable>] [-Properties <String[]>]
 [-Sort <String[]>] [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotHubDbRow [-Table] <String> [-RowId] <String[]> [-Draft] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns a HubDB table's published rows, or with -Draft its draft rows.
-RowId returns specific rows (several are read in one batch call).
-Filter adds HubDB's column filters, e.g @{ price__gt = 10; 'title__contains' = 'pro' }.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotHubDbRow -Table products -Filter @{ price__gt = 10 } -Sort '-price'
```

### EXAMPLE 2
```powershell
Get-HubSpotHubDbRow -Table products -RowId 537513035985 -Draft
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

### -RowId
The rows' IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Draft
Returns the draft rows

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

### -Filter
Column filters, e.g @{ price__gt = 10 }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The columns to return, by default all

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Columns to sort by, e.g -price for descending order

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Archived
Returns archived rows

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of rows to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. Rows with id, name, path, values, childTableId, createdAt, updatedAt and publishedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide)

