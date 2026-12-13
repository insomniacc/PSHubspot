function New-HubSpotCampaign {
    <#
    .SYNOPSIS
        Creates marketing campaigns
    .DESCRIPTION
        Creates a marketing campaign. -Properties takes other campaign properties, such as hs_notes, hs_audience, hs_currency_code, hs_campaign_status or hs_utm.
        Several campaigns can be piped in as property hashtables with -InputObject, they are created in one batch call.
    .OUTPUTS
        PSCustomObject. The campaign, or the batch's results.
    .EXAMPLE
        New-HubSpotCampaign -Name 'Spring launch' -StartDate 2026-03-01 -EndDate 2026-05-31 -Properties @{ hs_campaign_status = 'planned' }
    .EXAMPLE
        @{ hs_name = 'Webinar series' }, @{ hs_name = 'Trade show' } | New-HubSpotCampaign
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/create-campaign
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Single')]
        [string]
        #The campaign's name, unique in the account
        $Name,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #The campaign's start date
        $StartDate,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #The campaign's end date
        $EndDate,
        [Parameter(ParameterSetName = 'Single')]
        [hashtable]
        #Other campaign properties
        $Properties = @{},
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Campaigns' properties, each with at least hs_name
        $InputObject
    )

    begin {
        $Campaigns = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Campaigns.Add(@{ properties = $_ }) }
        }else{
            $Props = $Properties.Clone()
            $Props.hs_name = $Name
            if($StartDate){ $Props.hs_start_date = $StartDate.ToString('yyyy-MM-dd') }
            if($EndDate){ $Props.hs_end_date = $EndDate.ToString('yyyy-MM-dd') }
            $Campaigns.Add(@{ properties = $Props })
        }
    }

    end {
        if(-not $Campaigns.Count -or -not $PSCmdlet.ShouldProcess("$($Campaigns.Count) campaigns", 'Create')){ return }
        if($Campaigns.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09' -Method Post -Body $Campaigns[0]
        }else{
            (Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09/batch/create' -Method Post -Body @{ inputs = $Campaigns.ToArray() }).results
        }
    }
}
