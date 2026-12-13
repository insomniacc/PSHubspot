function Set-HubSpotTaskSeries {
    <#
    .SYNOPSIS
        Changes a task's repeat schedule
    .DESCRIPTION
        Updates a recurring series' schedule, status or task properties. Only the given settings change.
    .OUTPUTS
        PSCustomObject. The series.
    .EXAMPLE
        Set-HubSpotTaskSeries -TaskId 123 -RepeatInterval 'FREQ=MONTHLY;BYMONTHDAY=1'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/task-series/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The ID of a task in the series
        $TaskId,
        [Parameter()]
        [string]
        #The schedule as an RFC 5545 RRULE without the RRULE: prefix, e.g FREQ=WEEKLY;BYDAY=MO,WE,FR
        $RepeatInterval,
        [Parameter()]
        [datetime]
        #When the series starts
        $StartsAt,
        [Parameter()]
        [string]
        #The series' repeat status
        $RepeatStatus,
        [Parameter()]
        [hashtable]
        #Properties for the series' tasks
        $Properties
    )

    process {
        $Series = @{}
        if($RepeatInterval){ $Series.repeatInterval = $RepeatInterval }
        if($StartsAt){ $Series.startsAt = $StartsAt.ToUniversalTime().ToString('o') }
        if($RepeatStatus){ $Series.repeatStatus = $RepeatStatus }
        $Body = @{}
        if($Series.Count){ $Body.series = $Series }
        if($Properties){ $Body.properties = $Properties }
        if($PSCmdlet.ShouldProcess("task series of $TaskId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "crm/task-series/2026-09/$TaskId" -Method Patch -Body $Body
        }
    }
}
