function Get-HubSpotForecastSubmission {
    <#
    .SYNOPSIS
        Retrieves forecast submissions
    .DESCRIPTION
        Returns the events of users submitting forecasts, optionally between two dates.
    .OUTPUTS
        PSCustomObject. Forecast submission events.
    .EXAMPLE
        Get-HubSpotForecastSubmission -After (Get-Date).AddDays(-7)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter()]
        [datetime]
        #Only returns submissions after this time
        $After,
        [Parameter()]
        [datetime]
        #Only returns submissions before this time
        $Before,
        [Parameter()]
        [int]
        #The maximum number of submissions to return
        $Limit = 0
    )

    $Query = @{ limit = 100 }
    if($After){ $Query.occurredAfter = ([DateTimeOffset]$After).ToUnixTimeMilliseconds() }
    if($Before){ $Query.occurredBefore = ([DateTimeOffset]$Before).ToUnixTimeMilliseconds() }
    Invoke-HubSpotRestMethod -Uri 'forecast-submissions/2026-09/events' -Query $Query -Paginate -Limit $Limit
}
