function Get-HubSpotMeetingLinkAvailability {
    <#
    .SYNOPSIS
        Retrieves the free times of a meeting link
    .DESCRIPTION
        Returns the times a meeting link can be booked in a month, by default the current month.
    .OUTPUTS
        PSCustomObject. linkAvailability (linkAvailabilityByDuration, keyed by meeting length in milliseconds, with availabilities in epoch milliseconds, and hasMore) and allUsersBusyTimes.
    .EXAMPLE
        Get-HubSpotMeetingLinkAvailability -Slug jane-doe -TimeZone Europe/London -MonthOffset 1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-availability
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The link's slug, the end of its URL
        $Slug,
        [Parameter(Mandatory)]
        [string]
        #The time zone, e.g Europe/London
        $TimeZone,
        [Parameter()]
        [int]
        #Months after the current month, e.g 1 for next month
        $MonthOffset
    )

    process {
        Invoke-HubSpotRestMethod -Uri "scheduler/2026-09/meetings/meeting-links/book/availability-page/$([uri]::EscapeDataString($Slug))" -Query @{ timezone = $TimeZone; monthOffset = $MonthOffset }
    }
}
