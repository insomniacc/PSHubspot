function Get-HubSpotTaskSeries {
    <#
    .SYNOPSIS
        Retrieves a task's repeat schedule
    .DESCRIPTION
        Returns the recurring series of a repeating task.
    .OUTPUTS
        PSCustomObject. The series, with its schedule and task properties.
    .EXAMPLE
        Get-HubSpotTaskSeries -TaskId 123 -Properties hs_task_subject
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/task-series/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The ID of a task in the series
        $TaskId,
        [Parameter()]
        [string[]]
        #Task properties to return
        $Properties
    )

    process {
        Invoke-HubSpotRestMethod -Uri "crm/task-series/2026-09/$TaskId" -Query @{ properties = $Properties }
    }
}
