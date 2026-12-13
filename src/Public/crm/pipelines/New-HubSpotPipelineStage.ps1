function New-HubSpotPipelineStage {
    <#
    .SYNOPSIS
        Adds a stage to a pipeline
    .DESCRIPTION
        Creates a stage. Deal stages need metadata.probability (0 to 1), ticket stages need metadata.ticketState (OPEN or CLOSED).
    .OUTPUTS
        PSCustomObject. The new stage.
    .EXAMPLE
        New-HubSpotPipelineStage -ObjectType deals -PipelineId default -Label 'Negotiation' -DisplayOrder 4 -Metadata @{ probability = '0.7' }
    .EXAMPLE
        New-HubSpotPipelineStage -ObjectType tickets -PipelineId 0 -Label 'Escalated' -DisplayOrder 2 -Metadata @{ ticketState = 'OPEN' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(Mandatory)]
        [string]
        #The stage's label
        $Label,
        [Parameter(Mandatory)]
        [int]
        #The stage's position in the pipeline
        $DisplayOrder,
        [Parameter()]
        [hashtable]
        #Stage settings, e.g probability for deals or ticketState for tickets
        $Metadata = @{},
        [Parameter()]
        [string]
        #A custom ID for the stage, by default HubSpot generates one
        $StageId
    )

    if($PSCmdlet.ShouldProcess("$ObjectType pipeline $PipelineId", "Add stage $Label")){
        $Body = @{ label = $Label; displayOrder = $DisplayOrder; metadata = $Metadata }
        if($StageId){ $Body.stageId = $StageId }
        Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId/stages" -Method Post -Body $Body
    }
}
