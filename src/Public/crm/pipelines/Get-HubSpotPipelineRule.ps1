function Get-HubSpotPipelineRule {
    <#
    .SYNOPSIS
        Retrieves a pipeline's governance rules
    .DESCRIPTION
        Returns the rules of a pipeline: stage approvals, no skipping stages, no moving backwards and which stages records can be created in.
        Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.
    .OUTPUTS
        PSCustomObject. The pipeline's rules.
    .EXAMPLE
        Get-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default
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
        Invoke-HubSpotRestMethod -Uri "crm/pipelines-rules/2026-09/$ObjectTypeId/$PipelineId"
    }
}
