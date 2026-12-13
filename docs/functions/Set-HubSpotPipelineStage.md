---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPipelineStage
schema: 2.0.0
---

# Set-HubSpotPipelineStage

## SYNOPSIS
Updates a pipeline stage

## SYNTAX

```
Set-HubSpotPipelineStage [-ObjectType] <String> [-PipelineId] <String> [-StageId] <String> [[-Label] <String>]
 [[-DisplayOrder] <Int32>] [[-Metadata] <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Changes a stage's label, position or metadata.
Only the given settings change.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId 123 -Label 'Negotiating' -Metadata @{ probability = '0.8' }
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

### -StageId
The stage's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Label
The stage's label

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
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

Required: False
Position: 5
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
Position: 6
Default value: @{}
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

PSCustomObject. The updated stage.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

