---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPipelineStagePermission
schema: 2.0.0
---

# Set-HubSpotPipelineStagePermission

## SYNOPSIS
Sets who can move records into the stages of a pipeline

## SYNTAX

```
Set-HubSpotPipelineStagePermission [-ObjectTypeId] <String> [-PipelineId] <String> [-Stages] <Object[]>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets the stage edit permissions of a pipeline.
Each stage entry needs pipelineStageId, permissionMode (OPEN or RESTRICTED),
superAdmin, teamIds and userIds.
Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPipelineStagePermission -ObjectTypeId 0-3 -PipelineId default -Stages @{ pipelineStageId = 'closedwon'; permissionMode = 'RESTRICTED'; superAdmin = $true; teamIds = @('42'); userIds = @() }
```

## PARAMETERS

### -ObjectTypeId
The object type ID, e.g 0-3 for deals or 0-5 for tickets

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

### -Stages
The permissions of each stage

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

PSCustomObject. The permissions of each stage.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide)

