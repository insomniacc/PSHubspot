function Complete-HubSpotWorkflowActionCallback {
    <#
    .SYNOPSIS
        Completes blocked custom workflow action executions
    .DESCRIPTION
        Tells HubSpot a custom workflow action that answered with a blocking response has finished, so the workflow continues with its output fields.
        Several callbacks can be piped in with -InputObject, they are completed in one batch call. Needs an OAuth app with a workflows scope.
    .OUTPUTS
        None.
    .EXAMPLE
        Complete-HubSpotWorkflowActionCallback -CallbackId 'ap-123-456-7-8' -OutputFields @{ hs_execution_state = 'SUCCESS' }
    .EXAMPLE
        $Done | ForEach-Object { @{ callbackId = $_.callbackId; outputFields = @{ hs_execution_state = 'SUCCESS' }; typedOutputs = @{} } } | Complete-HubSpotWorkflowActionCallback
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/complete-callback
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/callbacks/batch-complete-callbacks
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Single')]
        [string]
        #The callback's ID, from the action's request
        $CallbackId,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [hashtable]
        #The action's output fields
        $OutputFields,
        [Parameter(ParameterSetName = 'Single')]
        [hashtable]
        #The action's typed outputs
        $TypedOutputs = @{},
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #Why the execution failed
        $FailureReasonType,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole completions, each with callbackId, outputFields and typedOutputs
        $InputObject
    )

    begin {
        $All = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $All.Add($_) }
        }else{
            $Completion = @{ callbackId = $CallbackId; outputFields = $OutputFields; typedOutputs = $TypedOutputs }
            if($FailureReasonType){ $Completion.failureReasonType = $FailureReasonType }
            $All.Add($Completion)
        }
    }

    end {
        if(-not $All.Count -or -not $PSCmdlet.ShouldProcess("$($All.Count) callbacks", 'Complete')){ return }
        if($All.Count -eq 1){
            $Completion = $All[0].Clone()
            $Id = $Completion.callbackId; $Completion.Remove('callbackId')
            Invoke-HubSpotRestMethod -Uri "automation/actions/callbacks/2026-09/$Id/complete" -Method Post -Body $Completion
        }else{
            Invoke-HubSpotRestMethod -Uri 'automation/actions/callbacks/2026-09/complete' -Method Post -Body @{ inputs = $All.ToArray() }
        }
    }
}
