function Get-HubSpotPipelineStagePermission {
    <#
    .SYNOPSIS
        Retrieves who can move records into each stage of a pipeline
    .DESCRIPTION
        Returns the stage edit permissions of a pipeline.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The permissions of each stage.
    .EXAMPLE
        Get-HubSpotPipelineStagePermission -ObjectTypeId 0-3 -PipelineId default
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals or 0-5 for tickets
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The pipeline's ID
        $PipelineId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId/stage-edit-permissions"
    }
}
