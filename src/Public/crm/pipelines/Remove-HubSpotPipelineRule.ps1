function Remove-HubSpotPipelineRule {
    <#
    .SYNOPSIS
        Removes a pipeline's governance rules
    .DESCRIPTION
        Deletes every governance rule of a pipeline.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .EXAMPLE
        Remove-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        if($PSCmdlet.ShouldProcess("pipeline $PipelineId", 'Remove all rules')){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId" -Method Delete
        }
    }
}
