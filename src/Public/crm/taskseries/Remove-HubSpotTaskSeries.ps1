function Remove-HubSpotTaskSeries {
    <#
    .SYNOPSIS
        Stops a task from repeating
    .DESCRIPTION
        Stops a task's recurring series: Get-HubSpotTaskSeries then returns it with repeatStatus STOPPED_BY_USER.
    .EXAMPLE
        Remove-HubSpotTaskSeries -TaskId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/task-series/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The ID of a task in the series
        $TaskId
    )

    process {
        if($PSCmdlet.ShouldProcess("task series of $TaskId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/task-series/2026-09/$TaskId" -Method Delete
        }
    }
}
