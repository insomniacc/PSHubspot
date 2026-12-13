---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Add-HubSpotDataSourceRecord
schema: 2.0.0
---

# Add-HubSpotDataSourceRecord

## SYNOPSIS
Adds records to a JSON data source

## SYNTAX

```
Add-HubSpotDataSourceRecord [-Id] <String> [-Record] <Object[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Pushes records to a JSON data source in batches of 100,000.
With a record ID column, records with an existing ID update it, the others are added.

## EXAMPLES

### EXAMPLE 1
```powershell
Import-Csv .\signups.csv | Add-HubSpotDataSourceRecord -Id 145431997
```

## PARAMETERS

### -Id
The data source ID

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

### -Record
The records, as hashtables or objects with the data source's columns

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. datasourceId, datasourceName and previewLink, per batch.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/guide](https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/guide)

