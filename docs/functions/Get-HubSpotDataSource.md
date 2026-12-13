---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotDataSource
schema: 2.0.0
---

# Get-HubSpotDataSource

## SYNOPSIS
Retrieves Data Studio data sources

## SYNTAX

```
Get-HubSpotDataSource [-Id] <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns data sources by ID, with their columns and the status of their last ingestion.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotDataSource -Id 145431997
```

## PARAMETERS

### -Id
The data source IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: datasourceId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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

PSCustomObject. datasourceId, datasourceName, datasourceType (FILE or JSON), lastIngestionStatus (IN_PROGRESS, SUCCESSFUL or FAILED), columns and createdAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/get-datasource](https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/get-datasource)

