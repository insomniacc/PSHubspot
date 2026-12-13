function New-HubSpotPipeline {
    <#
    .SYNOPSIS
        Creates a pipeline
    .DESCRIPTION
        Creates a pipeline with its stages. Each stage needs a label, displayOrder and metadata:
        deal stages need metadata.probability (0 to 1), ticket stages need metadata.ticketState (OPEN or CLOSED).
    .OUTPUTS
        PSCustomObject. The new pipeline.
    .EXAMPLE
        $Stages = @{ label = 'Open'; displayOrder = 0; metadata = @{ probability = '0.2' } }, @{ label = 'Won'; displayOrder = 1; metadata = @{ probability = '1.0' } }
        New-HubSpotPipeline -ObjectType deals -Label 'Partner deals' -Stages $Stages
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
        #The pipeline's label
        $Label,
        [Parameter(Mandatory)]
        [object[]]
        #The stages, each with label, displayOrder, metadata and optionally stageId
        $Stages,
        [Parameter()]
        [int]
        #The position of the pipeline in lists, pipelines with the same order are sorted by label
        $DisplayOrder = 0,
        [Parameter()]
        [string]
        #A custom ID for the pipeline, by default HubSpot generates one
        $PipelineId
    )

    if($PSCmdlet.ShouldProcess($Label, "Create $ObjectType pipeline")){
        $Body = @{ label = $Label; displayOrder = $DisplayOrder; stages = @($Stages) }
        if($PipelineId){ $Body.pipelineId = $PipelineId }
        Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType" -Method Post -Body $Body
    }
}
