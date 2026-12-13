---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotObjectTag
schema: 2.0.0
---

# Set-HubSpotObjectTag

## SYNOPSIS
Updates a record tag

## SYNTAX

```
Set-HubSpotObjectTag [-ObjectTypeId] <String> [-TagId] <String> [[-Name] <String>] [[-Color] <String>]
 [[-FilterBranch] <Object>] [[-Description] <String>] [[-PipelineId] <String[]>] [-Replace]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Updates the given settings of a tag, the others are kept.
-Description '' clears the description.
-Replace replaces every setting instead: -Name, -Color and -FilterBranch are then required, and settings left out are cleared.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -Name 'Huge deal' -Color BLUE
```

### EXAMPLE 2
```powershell
Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -PipelineId @()
```

### EXAMPLE 3
```powershell
$Tag = Get-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12
Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -Name $Tag.name -Color $Tag.color -FilterBranch $Tag.filterBranch -Replace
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

### -TagId
The tag's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The tag's name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Color
The tag's color

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -FilterBranch
The filters records must match to show the tag

```yaml
Type: System.Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Description
The tag's description, '' clears it

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PipelineId
Only shows the tag on records in these pipelines, @() for all pipelines

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: filterPipelineIds

Required: False
Position: 7
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Replace
Replaces every setting (PUT) instead of updating the given ones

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

PSCustomObject. The updated tag.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide)

