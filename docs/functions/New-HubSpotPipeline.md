---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotPipeline
schema: 2.0.0
---

# New-HubSpotPipeline

## SYNOPSIS
Creates a pipeline

## SYNTAX

```
New-HubSpotPipeline [-ObjectType] <String> [-Label] <String> [-Stages] <Object[]> [[-DisplayOrder] <Int32>]
 [[-PipelineId] <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a pipeline with its stages.
Each stage needs a label, displayOrder and metadata:
deal stages need metadata.probability (0 to 1), ticket stages need metadata.ticketState (OPEN or CLOSED).

## EXAMPLES

### EXAMPLE 1
```powershell
$Stages = @{ label = 'Open'; displayOrder = 0; metadata = @{ probability = '0.2' } }, @{ label = 'Won'; displayOrder = 1; metadata = @{ probability = '1.0' } }
New-HubSpotPipeline -ObjectType deals -Label 'Partner deals' -Stages $Stages
```

## PARAMETERS

### -ObjectType
The object type, e.g deals or tickets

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

### -Label
The pipeline's label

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

### -Stages
The stages, each with label, displayOrder, metadata and optionally stageId

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayOrder
The position of the pipeline in lists, pipelines with the same order are sorted by label

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -PipelineId
A custom ID for the pipeline, by default HubSpot generates one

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

PSCustomObject. The new pipeline.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

