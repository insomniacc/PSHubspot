function Set-HubSpotPipelineRule {
    <#
    .SYNOPSIS
        Updates a pipeline's governance rules
    .DESCRIPTION
        Changes the given rules of a pipeline, the others are kept. With -Replace every rule is replaced: -Rules then needs governanceValidationRules
        (with noBackwardsMovementRule, noSkippingStagesRule and objectCreationRule) and optionally approvalStage.
        Rule names are approvalStage, noBackwardsMovementRule, noSkippingStagesRule and objectCreationRule, see the example.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The pipeline's rules.
    .EXAMPLE
        Set-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default -Rules @{
            noSkippingStagesRule = @{ enabledForAllStages = $true; pipelineStageIds = @() }
            approvalStage = @{ pipelineStageId = 'contractsent'; approvalMode = 'ANY'; approverUserIds = @('123') }
        }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals or 0-5 for tickets
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(Mandatory)]
        [hashtable]
        #The rules to set
        $Rules,
        [Parameter()]
        [switch]
        #Replaces every rule instead of only the given ones
        $Replace
    )

    process {
        if($PSCmdlet.ShouldProcess("pipeline $PipelineId", 'Update rules')){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId" -Method $(if($Replace){ 'Put' }else{ 'Patch' }) -Body $Rules
        }
    }
}
