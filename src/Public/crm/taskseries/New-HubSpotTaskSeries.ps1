function New-HubSpotTaskSeries {
    <#
    .SYNOPSIS
        Makes a task repeat
    .DESCRIPTION
        Starts a recurring series from an existing task, on a schedule given as an RFC 5545 RRULE (without the RRULE: prefix).
    .OUTPUTS
        PSCustomObject. The series.
    .EXAMPLE
        New-HubSpotTaskSeries -TaskId 123 -RepeatInterval 'FREQ=WEEKLY;BYDAY=MO'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/task-series/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long]
        #The task to repeat
        $TaskId,
        [Parameter(Mandatory)]
        [string]
        #The schedule as an RFC 5545 RRULE without the RRULE: prefix, e.g FREQ=WEEKLY;BYDAY=MO,WE,FR
        $RepeatInterval,
        [Parameter()]
        [datetime]
        #When the series starts
        $StartsAt,
        [Parameter()]
        [hashtable]
        #Properties for the series' tasks
        $Properties = @{}
    )

    process {
        $Series = @{ repeatInterval = $RepeatInterval }
        if($StartsAt){ $Series.startsAt = $StartsAt.ToUniversalTime().ToString('o') }
        if($PSCmdlet.ShouldProcess("task $TaskId", 'Repeat')){
            Invoke-HubSpotRestMethod -Uri 'crm/task-series/2026-09' -Method Post -Body @{ taskId = $TaskId; series = $Series; properties = $Properties }
        }
    }
}
