function Start-HubSpotPipelineApproval {
    <#
    .SYNOPSIS
        Requests approval to move a record into a pipeline's approval stage
    .DESCRIPTION
        Starts the approval set up with the pipeline's approvalStage rule for a record.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The approval's status.
    .EXAMPLE
        Start-HubSpotPipelineApproval -ObjectTypeId 0-3 -PipelineId default -ObjectId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals or 0-5 for tickets
        $ObjectTypeId,
        [Parameter(Mandatory)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long]
        #The record's ID
        $ObjectId
    )

    process {
        if($PSCmdlet.ShouldProcess("record $ObjectId", 'Request approval')){
            Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId/approvals/start" -Method Post -Body @{ objectId = $ObjectId }
        }
    }
}
