function Remove-HubSpotPipeline {
    <#
    .SYNOPSIS
        Deletes a pipeline
    .DESCRIPTION
        Deletes a pipeline and its stages. -ValidateUsage makes HubSpot refuse when records or other tools still use it.
    .EXAMPLE
        Remove-HubSpotPipeline -ObjectType deals -PipelineId 123 -ValidateUsage
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        [Parameter()]
        [switch]
        #Fails instead of deleting a pipeline that is still in use
        $ValidateUsage
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType pipeline $PipelineId", 'Delete')){
            $Query = @{ validateReferencesBeforeDelete = $ValidateUsage.IsPresent; validateDealStageUsagesBeforeDelete = $ValidateUsage.IsPresent }
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId" -Method Delete -Query $Query
        }
    }
}
