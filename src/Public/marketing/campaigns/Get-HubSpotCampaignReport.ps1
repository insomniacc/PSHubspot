function Get-HubSpotCampaignReport {
    <#
    .SYNOPSIS
        Retrieves a campaign's metrics, revenue or contacts
    .DESCRIPTION
        Returns a campaign's metrics (Metrics, e.g sessions and new contacts), its attributed revenue (Revenue, optionally by -AttributionModel),
        or the IDs of the contacts it reached (Contacts, by -ContactType), for a period when -StartDate and -EndDate are given.
    .OUTPUTS
        PSCustomObject. The metrics or revenue, or contact references with id.
    .EXAMPLE
        Get-HubSpotCampaignReport -CampaignId $Guid -Type Metrics -StartDate 2026-01-01 -EndDate 2026-03-31
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-metrics
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-revenue-report
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-contact-ids
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('Metrics', 'Revenue', 'Contacts')]
        [string]
        #The report to return
        $Type,
        [Parameter()]
        [ValidateSet('contactFirstTouch', 'contactLastTouch', 'influencedContacts')]
        [string]
        #With Contacts, which contacts to return: first touch, last touch or influenced
        $ContactType,
        [Parameter()]
        [ValidateSet('LINEAR', 'FIRST_INTERACTION', 'LAST_INTERACTION', 'FULL_PATH', 'U_SHAPED', 'W_SHAPED', 'TIME_DECAY', 'J_SHAPED', 'INVERSE_J_SHAPED')]
        [string]
        #With Revenue, the attribution model (which ones are available depends on the subscription)
        $AttributionModel,
        [Parameter()]
        [datetime]
        #The start of the period
        $StartDate,
        [Parameter()]
        [datetime]
        #The end of the period
        $EndDate
    )

    process {
        $Query = @{}
        if($StartDate){ $Query.startDate = $StartDate.ToString('yyyy-MM-dd') }
        if($EndDate){ $Query.endDate = $EndDate.ToString('yyyy-MM-dd') }
        $Uri = "marketing/campaigns/2026-09/$CampaignId/reports"
        switch($Type){
            'Metrics' { Invoke-HubSpotRestMethod -Uri "$Uri/metrics" -Query $Query }
            'Revenue' {
                $Query.attributionModel = $AttributionModel
                Invoke-HubSpotRestMethod -Uri "$Uri/revenue" -Query $Query
            }
            'Contacts' {
                if(-not $ContactType){ throw 'The Contacts report needs -ContactType' }
                $Query.limit = 100
                Invoke-HubSpotRestMethod -Uri "$Uri/contacts/$ContactType" -Query $Query -Paginate
            }
        }
    }
}
