function Get-HubSpotMarketingEmailStatistic {
    <#
    .SYNOPSIS
        Retrieves marketing email statistics
    .DESCRIPTION
        Returns the combined send statistics of marketing emails sent in a time span, or with -Interval the statistics per interval (e.g per day).
    .OUTPUTS
        PSCustomObject. Aggregated statistics, or one result per interval.
    .EXAMPLE
        Get-HubSpotMarketingEmailStatistic -Start (Get-Date).AddDays(-30) -End (Get-Date)
    .EXAMPLE
        Get-HubSpotMarketingEmailStatistic -EmailId 123 -Start (Get-Date).AddDays(-7) -End (Get-Date) -Interval DAY
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/statistics/get-statistics
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [datetime]
        #The start of the time span
        $Start,
        [Parameter(Mandatory)]
        [datetime]
        #The end of the time span
        $End,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long[]]
        #Only includes these emails
        $EmailId,
        [Parameter()]
        [ValidateSet('SECOND', 'MINUTE', 'QUARTER_HOUR', 'HOUR', 'DAY', 'WEEK', 'MONTH', 'QUARTER', 'YEAR')]
        [string]
        #Returns the statistics per interval
        $Interval,
        [Parameter()]
        [string]
        #Only returns this statistic (without -Interval)
        $Property
    )

    begin {
        $Ids = [System.Collections.Generic.List[long]]::new()
    }

    process {
        if($EmailId){ $EmailId | ForEach-Object { $Ids.Add($_) } }
    }

    end {
        $Query = @{
            startTimestamp = $Start.ToUniversalTime().ToString('o')
            endTimestamp   = $End.ToUniversalTime().ToString('o')
            emailIds       = $Ids.ToArray()
        }
        if($Interval){
            $Query.interval = $Interval
            (Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09/statistics/histogram' -Query $Query).results
        }else{
            $Query.property = $Property
            Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09/statistics/list' -Query $Query
        }
    }
}
