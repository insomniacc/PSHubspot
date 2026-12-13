function Get-HubSpotSequencePerformance {
    <#
    .SYNOPSIS
        Retrieves a sales sequence's performance
    .DESCRIPTION
        Returns a service account's sequence's totals (enrolled, opened, clicked, replied, meetings booked, revenue...), its company metrics, and figures per step and over time.
    .OUTPUTS
        PSCustomObject. sequenceId, summary, companyMetrics, steps, timeline and statusByStep.
    .EXAMPLE
        Get-HubSpotSequencePerformance -SequenceId 952896710 -Interval DAY
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/retrieve-performance
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The sequence's ID
        $SequenceId,
        [string]
        #The timeline's interval, WEEK by default
        $Interval
    )

    process {
        Invoke-HubSpotRestMethod -Uri "automation/sequences/2026-09/serviceaccounts/sequences/$SequenceId/performance" -Query @{ timelineInterval = $Interval }
    }
}
