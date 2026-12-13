function Get-HubSpotPipelineAudit {
    <#
    .SYNOPSIS
        Retrieves the change history of a pipeline or stage
    .DESCRIPTION
        Returns the audit log of a pipeline, or of one of its stages, newest first.
    .OUTPUTS
        PSCustomObject. Audit entries with action, timestamp, portalId, identifier and rawObject.
    .EXAMPLE
        Get-HubSpotPipelineAudit -ObjectType deals -PipelineId default
    .EXAMPLE
        Get-HubSpotPipelineAudit -ObjectType deals -PipelineId default -StageId appointmentscheduled
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g deals or tickets
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The pipeline's ID
        $PipelineId,
        [Parameter()]
        [string]
        #The stage's ID, to return the stage's history instead of the pipeline's
        $StageId
    )

    process {
        $Uri = "crm/pipelines/2026-09/$ObjectType/$PipelineId" + $(if($StageId){ "/stages/$StageId" }) + '/audit'
        (Invoke-HubSpotRestMethod -Uri $Uri).results
    }
}
