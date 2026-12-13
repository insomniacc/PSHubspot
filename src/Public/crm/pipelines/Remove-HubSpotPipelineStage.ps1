function Remove-HubSpotPipelineStage {
    <#
    .SYNOPSIS
        Deletes a pipeline stage
    .DESCRIPTION
        Deletes a stage. -ValidateUsage makes HubSpot refuse when records or other tools still use it.
    .EXAMPLE
        Remove-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId 123 -ValidateUsage
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The stage's ID
        $StageId,
        [Parameter()]
        [switch]
        #Fails instead of deleting a stage that is still in use
        $ValidateUsage
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType pipeline $PipelineId stage $StageId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId/stages/$StageId" -Method Delete -Query @{ validateReferencesBeforeDelete = $ValidateUsage.IsPresent }
        }
    }
}
