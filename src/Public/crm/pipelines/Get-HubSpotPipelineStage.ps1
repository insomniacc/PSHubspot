function Get-HubSpotPipelineStage {
    <#
    .SYNOPSIS
        Retrieves the stages of a pipeline
    .DESCRIPTION
        Returns every stage of a pipeline, or one stage.
    .OUTPUTS
        PSCustomObject. The stages, with id, label, displayOrder and metadata.
    .EXAMPLE
        Get-HubSpotPipelineStage -ObjectType deals -PipelineId default
    .EXAMPLE
        Get-HubSpotPipelineStage -ObjectType tickets -PipelineId 0 -StageId 1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The stage's ID, by default all stages are returned
        $StageId
    )

    process {
        if($StageId){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId/stages/$StageId"
        }else{
            (Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId/stages").results
        }
    }
}
