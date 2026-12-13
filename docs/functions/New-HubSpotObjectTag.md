---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotObjectTag
schema: 2.0.0
---

# New-HubSpotObjectTag

## SYNOPSIS
Creates a record tag

## SYNTAX

```
New-HubSpotObjectTag [-ObjectTypeId] <String> [-Name] <String> [-Color] <String> [-FilterBranch] <Hashtable>
 [[-Description] <String>] [[-DisplayOrder] <Int32>] [[-PipelineId] <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a tag for an object type, shown on records that match -FilterBranch (in the format used by New-HubSpotList).

## EXAMPLES

### EXAMPLE 1
```powershell
$Filter = @{
    filterBranchType = 'OR'; filterBranchOperator = 'OR'; filters = @()
    filterBranches = @(@{ filterBranchType = 'AND'; filterBranchOperator = 'AND'; filterBranches = @()
        filters = @(@{ filterType = 'PROPERTY'; property = 'amount'; operation = @{ operationType = 'NUMBER'; operator = 'IS_GREATER_THAN'; value = 100000 } }) })
}
New-HubSpotObjectTag -ObjectTypeId 0-3 -Name 'Big deal' -Color 'ORANGE' -FilterBranch $Filter
```

## PARAMETERS

### -ObjectTypeId
The object type ID, e.g 0-3 for deals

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

### -Name
The tag's name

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

### -Color
The tag's color

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterBranch
The filters records must match to show the tag

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
The tag's description

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayOrder
The tag's position among the object type's tags

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -PipelineId
Only shows the tag on records in these pipelines

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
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

PSCustomObject. The new tag.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide)

