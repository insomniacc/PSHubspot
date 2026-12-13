---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotHubDbRow
schema: 2.0.0
---

# New-HubSpotHubDbRow

## SYNOPSIS
Adds rows to a HubDB table's draft

## SYNTAX

### Single (Default)
```
New-HubSpotHubDbRow [-Table] <String> [-Values] <Hashtable> [-Name <String>] [-Path <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotHubDbRow [-Table] <String> -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Adds a row to a HubDB table's draft; publish it with Publish-HubSpotHubDbTable.
Several rows can be piped in with -InputObject (each with values, and optionally name, path, childTableId, displayIndex), they are created in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotHubDbRow -Table products -Values @{ title = 'Widget'; price = 10 }
```

### EXAMPLE 2
```powershell
Import-Csv ./products.csv | ForEach-Object { @{ values = @{ title = $_.Title; price = [double]$_.Price } } } | New-HubSpotHubDbRow -Table products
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

### -Values
The row's values by column name

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The row's hs_name, the title of its dynamic page

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Path
The row's hs_path, the slug of its dynamic page

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Whole rows, each with values

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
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

PSCustomObject. The rows.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide)

