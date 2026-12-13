---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotImport
schema: 2.0.0
---

# New-HubSpotImport

## SYNOPSIS
Imports records from a CSV or Excel file

## SYNTAX

### Mapping (Default)
```
New-HubSpotImport -Path <String[]> -ObjectTypeId <String> -ColumnMapping <Hashtable> [-Name <String>]
 [-Operation <String>] [-DateFormat <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Request
```
New-HubSpotImport -Path <String[]> -Request <Hashtable> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Starts importing a file into one object type, mapping its columns (by header) to properties with -ColumnMapping.
For several files or object types, give the whole import request with -Request; its files\[\].fileName must match the files in -Path.
The import runs in the background: check it with Get-HubSpotImport and Get-HubSpotImportError.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotImport -Path ./contacts.csv -ObjectTypeId 0-1 -ColumnMapping @{ 'Email' = 'email'; 'First Name' = 'firstname' }
```

### EXAMPLE 2
```powershell
$Request = @{
    name = 'Contacts and companies'
    files = @(@{ fileName = 'people.csv'; fileFormat = 'CSV'; fileImportPage = @{ hasHeader = $true; columnMappings = @(
        @{ columnObjectTypeId = '0-1'; columnName = 'Email'; propertyName = 'email' }
        @{ columnObjectTypeId = '0-2'; columnName = 'Company'; propertyName = 'name' }
    ) } })
}
New-HubSpotImport -Path ./people.csv -Request $Request
```

## PARAMETERS

### -Path
The files to import (CSV, XLS or XLSX)

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectTypeId
The object type ID to import into, e.g 0-1 for contacts

```yaml
Type: System.String
Parameter Sets: Mapping
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ColumnMapping
Column headers and the properties they map to

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Mapping
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The import's name, by default the file's name

```yaml
Type: System.String
Parameter Sets: Mapping
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Operation
Whether existing records are updated, new ones created, or both

```yaml
Type: System.String
Parameter Sets: Mapping
Aliases:

Required: False
Position: Named
Default value: UPSERT
Accept pipeline input: False
Accept wildcard characters: False
```

### -DateFormat
The format of dates in the file

```yaml
Type: System.String
Parameter Sets: Mapping
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Request
The whole import request, see the example

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Request
Aliases:

Required: True
Position: Named
Default value: None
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

PSCustomObject. The import, with its id and state.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide)

