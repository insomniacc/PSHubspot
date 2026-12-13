function Set-HubSpotPipeline {
    <#
    .SYNOPSIS
        Updates a pipeline
    .DESCRIPTION
        Changes a pipeline's label or display order. With -Stages the whole pipeline is replaced: stages left out are deleted,
        so -Label and -DisplayOrder are needed too. -ValidateUsage makes HubSpot refuse to delete stages that records or other tools still use.
    .OUTPUTS
        PSCustomObject. The updated pipeline.
    .EXAMPLE
        Set-HubSpotPipeline -ObjectType deals -PipelineId 123 -Label 'Partner deals (EMEA)'
    .EXAMPLE
        $Pipeline = Get-HubSpotPipeline -ObjectType deals -PipelineId 123
        $Stages = @($Pipeline.stages | Select-Object @{ n = 'stageId'; e = { $_.id } }, label, displayOrder, metadata) + @{ label = 'Lost'; displayOrder = 9; metadata = @{ probability = '0.0' } }
        Set-HubSpotPipeline -ObjectType deals -PipelineId 123 -Label $Pipeline.label -DisplayOrder $Pipeline.displayOrder -Stages $Stages -ValidateUsage
        Replaces the pipeline, adding a stage and keeping the existing ones
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Update')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(ParameterSetName = 'Update')]
        [Parameter(Mandatory, ParameterSetName = 'Replace')]
        [string]
        #The pipeline's label
        $Label,
        [Parameter(ParameterSetName = 'Update')]
        [Parameter(Mandatory, ParameterSetName = 'Replace')]
        [int]
        #The position of the pipeline in lists
        $DisplayOrder,
        [Parameter(Mandatory, ParameterSetName = 'Replace')]
        [object[]]
        #Every stage the pipeline keeps, each with label, displayOrder, metadata and stageId (for existing stages)
        $Stages,
        [Parameter()]
        [switch]
        #Fails instead of deleting stages that are still in use
        $ValidateUsage
    )

    process {
        $Body = @{}
        if($PSBoundParameters.ContainsKey('Label')){ $Body.label = $Label }
        if($PSBoundParameters.ContainsKey('DisplayOrder')){ $Body.displayOrder = $DisplayOrder }
        if($Stages){ $Body.stages = @($Stages) }
        $Query = @{ validateReferencesBeforeDelete = $ValidateUsage.IsPresent; validateDealStageUsagesBeforeDelete = $ValidateUsage.IsPresent }

        if($PSCmdlet.ShouldProcess("$ObjectType pipeline $PipelineId", $PSCmdlet.ParameterSetName)){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId" -Method $(if($Stages){ 'Put' }else{ 'Patch' }) -Query $Query -Body $Body
        }
    }
}
