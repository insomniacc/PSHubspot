function Set-HubSpotPipelineStage {
    <#
    .SYNOPSIS
        Updates a pipeline stage
    .DESCRIPTION
        Changes a stage's label, position or metadata. Only the given settings change.
    .OUTPUTS
        PSCustomObject. The updated stage.
    .EXAMPLE
        Set-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId 123 -Label 'Negotiating' -Metadata @{ probability = '0.8' }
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
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The stage's ID
        $StageId,
        [Parameter()]
        [string]
        #The stage's label
        $Label,
        [Parameter()]
        [int]
        #The stage's position in the pipeline
        $DisplayOrder,
        [Parameter()]
        [hashtable]
        #Stage settings, e.g probability for deals or ticketState for tickets
        $Metadata = @{}
    )

    process {
        # metadata is required by the API, an empty object leaves it unchanged
        $Body = @{ metadata = $Metadata }
        if($Label){ $Body.label = $Label }
        if($PSBoundParameters.ContainsKey('DisplayOrder')){ $Body.displayOrder = $DisplayOrder }

        if($PSCmdlet.ShouldProcess("$ObjectType pipeline $PipelineId stage $StageId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId/stages/$StageId" -Method Patch -Body $Body
        }
    }
}
