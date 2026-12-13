---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotImport
schema: 2.0.0
---

# Get-HubSpotImport

## SYNOPSIS
Retrieves imports

## SYNTAX

### List (Default)
```
Get-HubSpotImport [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotImport -ImportId <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's imports, newest first, or one import.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotImport -Limit 10
```

### EXAMPLE 2
```powershell
(Get-HubSpotImport -ImportId 123).metadata.counters
```

## PARAMETERS

### -ImportId
The import's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Limit
The maximum number of imports to return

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

PSCustomObject. Imports with id, importName, state (STARTED, PROCESSING, DONE, FAILED, CANCELED, DEFERRED, REVERTED) and metadata.counters.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide)

