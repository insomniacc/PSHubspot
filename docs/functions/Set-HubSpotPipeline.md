---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPipeline
schema: 2.0.0
---

# Set-HubSpotPipeline

## SYNOPSIS
Updates a pipeline

## SYNTAX

### Update (Default)
```
Set-HubSpotPipeline -ObjectType <String> -PipelineId <String> [-Label <String>] [-DisplayOrder <Int32>]
 [-ValidateUsage] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Replace
```
Set-HubSpotPipeline -ObjectType <String> -PipelineId <String> -Label <String> -DisplayOrder <Int32>
 -Stages <Object[]> [-ValidateUsage] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Changes a pipeline's label or display order.
With -Stages the whole pipeline is replaced: stages left out are deleted,
so -Label and -DisplayOrder are needed too.
-ValidateUsage makes HubSpot refuse to delete stages that records or other tools still use.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPipeline -ObjectType deals -PipelineId 123 -Label 'Partner deals (EMEA)'
```

### EXAMPLE 2
```powershell
$Pipeline = Get-HubSpotPipeline -ObjectType deals -PipelineId 123
$Stages = @($Pipeline.stages | Select-Object @{ n = 'stageId'; e = { $_.id } }, label, displayOrder, metadata) + @{ label = 'Lost'; displayOrder = 9; metadata = @{ probability = '0.0' } }
Set-HubSpotPipeline -ObjectType deals -PipelineId 123 -Label $Pipeline.label -DisplayOrder $Pipeline.displayOrder -Stages $Stages -ValidateUsage
Replaces the pipeline, adding a stage and keeping the existing ones
```

## PARAMETERS

### -ObjectType
The object type, e.g deals or tickets

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PipelineId
The pipeline's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Label
The pipeline's label

```yaml
Type: System.String
Parameter Sets: Update
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.String
Parameter Sets: Replace
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DisplayOrder
The position of the pipeline in lists

```yaml
Type: System.Int32
Parameter Sets: Update
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.Int32
Parameter Sets: Replace
Aliases:

Required: True
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Stages
Every stage the pipeline keeps, each with label, displayOrder, metadata and stageId (for existing stages)

```yaml
Type: System.Object[]
Parameter Sets: Replace
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ValidateUsage
Fails instead of deleting stages that are still in use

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

PSCustomObject. The updated pipeline.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

