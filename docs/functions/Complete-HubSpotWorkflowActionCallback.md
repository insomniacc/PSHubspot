---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Complete-HubSpotWorkflowActionCallback
schema: 2.0.0
---

# Complete-HubSpotWorkflowActionCallback

## SYNOPSIS
Completes blocked custom workflow action executions

## SYNTAX

### Single (Default)
```
Complete-HubSpotWorkflowActionCallback [-CallbackId] <String> -OutputFields <Hashtable>
 [-TypedOutputs <Hashtable>] [-FailureReasonType <String>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Batch
```
Complete-HubSpotWorkflowActionCallback -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Tells HubSpot a custom workflow action that answered with a blocking response has finished, so the workflow continues with its output fields.
Several callbacks can be piped in with -InputObject, they are completed in one batch call.
Needs an OAuth app with a workflows scope.

## EXAMPLES

### EXAMPLE 1
```powershell
Complete-HubSpotWorkflowActionCallback -CallbackId 'ap-123-456-7-8' -OutputFields @{ hs_execution_state = 'SUCCESS' }
```

### EXAMPLE 2
```powershell
$Done | ForEach-Object { @{ callbackId = $_.callbackId; outputFields = @{ hs_execution_state = 'SUCCESS' }; typedOutputs = @{} } } | Complete-HubSpotWorkflowActionCallback
```

## PARAMETERS

### -CallbackId
The callback's ID, from the action's request

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutputFields
The action's output fields

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TypedOutputs
The action's typed outputs

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -FailureReasonType
Why the execution failed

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
Whole completions, each with callbackId, outputFields and typedOutputs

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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/complete-callback](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/complete-callback)

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/batch-complete-callbacks](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/batch-complete-callbacks)

