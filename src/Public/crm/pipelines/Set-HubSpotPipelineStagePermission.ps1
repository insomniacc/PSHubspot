function Set-HubSpotPipelineStagePermission {
    <#
    .SYNOPSIS
        Sets who can move records into the stages of a pipeline
    .DESCRIPTION
        Sets the stage edit permissions of a pipeline. Each stage entry needs pipelineStageId, permissionMode (OPEN or RESTRICTED),
        superAdmin, teamIds and userIds.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The permissions of each stage.
    .EXAMPLE
        Set-HubSpotPipelineStagePermission -ObjectTypeId 0-3 -PipelineId default -Stages @{ pipelineStageId = 'closedwon'; permissionMode = 'RESTRICTED'; superAdmin = $true; teamIds = @('42'); userIds = @() }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals or 0-5 for tickets
        $ObjectTypeId,
        [Parameter(Mandatory)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(Mandatory)]
        [object[]]
        #The permissions of each stage
        $Stages
    )

    if($PSCmdlet.ShouldProcess("pipeline $PipelineId", 'Set stage edit permissions')){
        Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId/stage-edit-permissions" -Method Put -Body @{ stages = @($Stages) }
    }
}
