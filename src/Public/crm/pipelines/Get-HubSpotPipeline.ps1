function Get-HubSpotPipeline {
    <#
    .SYNOPSIS
        Retrieves pipelines and their stages
    .DESCRIPTION
        Returns every pipeline of an object type (deals, tickets, appointments, courses, listings, leads, orders, services or custom objects), or one pipeline.
    .OUTPUTS
        PSCustomObject. The pipelines, each with its stages.
    .EXAMPLE
        Get-HubSpotPipeline -ObjectType deals
    .EXAMPLE
        (Get-HubSpotPipeline -ObjectType deals -PipelineId default).stages | Select-Object id, label
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The pipeline's ID, by default all pipelines are returned
        $PipelineId
    )

    process {
        if($PipelineId){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType/$PipelineId"
        }else{
            (Invoke-HubSpotRestMethod -Uri "crm/pipelines/2026-09/$ObjectType").results
        }
    }
}
