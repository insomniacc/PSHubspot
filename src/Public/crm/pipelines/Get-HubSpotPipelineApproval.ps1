function Get-HubSpotPipelineApproval {
    <#
    .SYNOPSIS
        Retrieves the approval status of a record
    .DESCRIPTION
        Returns the status of a record's approval in a pipeline with an approvalStage rule.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The approval's status.
    .EXAMPLE
        Get-HubSpotPipelineApproval -ObjectTypeId 0-3 -PipelineId default -ObjectId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide
    #>
    [CmdletBinding()]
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
        [string]
        #The record's ID
        $ObjectId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId/approvals/$ObjectId"
    }
}
