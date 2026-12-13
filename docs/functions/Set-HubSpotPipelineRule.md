---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPipelineRule
schema: 2.0.0
---

# Set-HubSpotPipelineRule

## SYNOPSIS
Updates a pipeline's governance rules

## SYNTAX

```
Set-HubSpotPipelineRule [-ObjectTypeId] <String> [-PipelineId] <String> [-Rules] <Hashtable> [-Replace]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Changes the given rules of a pipeline, the others are kept.
With -Replace every rule is replaced: -Rules then needs governanceValidationRules
(with noBackwardsMovementRule, noSkippingStagesRule and objectCreationRule) and optionally approvalStage.
Rule names are approvalStage, noBackwardsMovementRule, noSkippingStagesRule and objectCreationRule, see the example.
Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default -Rules @{
    noSkippingStagesRule = @{ enabledForAllStages = $true; pipelineStageIds = @() }
    approvalStage = @{ pipelineStageId = 'contractsent'; approvalMode = 'ANY'; approverUserIds = @('123') }
}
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
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Rules
The rules to set

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Replace
Replaces every rule instead of only the given ones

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

PSCustomObject. The pipeline's rules.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide)

