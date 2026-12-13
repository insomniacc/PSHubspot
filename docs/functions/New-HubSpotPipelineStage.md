---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotPipelineStage
schema: 2.0.0
---

# New-HubSpotPipelineStage

## SYNOPSIS
Adds a stage to a pipeline

## SYNTAX

```
New-HubSpotPipelineStage [-ObjectType] <String> [-PipelineId] <String> [-Label] <String>
 [-DisplayOrder] <Int32> [[-Metadata] <Hashtable>] [[-StageId] <String>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a stage.
Deal stages need metadata.probability (0 to 1), ticket stages need metadata.ticketState (OPEN or CLOSED).

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotPipelineStage -ObjectType deals -PipelineId default -Label 'Negotiation' -DisplayOrder 4 -Metadata @{ probability = '0.7' }
```

### EXAMPLE 2
```powershell
New-HubSpotPipelineStage -ObjectType tickets -PipelineId 0 -Label 'Escalated' -DisplayOrder 2 -Metadata @{ ticketState = 'OPEN' }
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

### -PipelineId
The pipeline's ID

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

### -Label
The stage's label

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

### -DisplayOrder
The stage's position in the pipeline

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Metadata
Stage settings, e.g probability for deals or ticketState for tickets

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -StageId
A custom ID for the stage, by default HubSpot generates one

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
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

PSCustomObject. The new stage.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

