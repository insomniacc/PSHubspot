function Get-HubSpotCampaign {
    <#
    .SYNOPSIS
        Retrieves marketing campaigns
    .DESCRIPTION
        Returns marketing campaigns, optionally filtered by name, or specific campaigns (several are read in one batch call).
        For campaigns read by ID, -StartDate and -EndDate add the metrics of the campaign's assets for that period.
    .OUTPUTS
        PSCustomObject. Campaigns with id and properties (and assets, by ID).
    .EXAMPLE
        Get-HubSpotCampaign -Name 'spring' -Properties hs_name, hs_start_date -Sort -createdAt
    .EXAMPLE
        Get-HubSpotCampaign -CampaignId $Guid -StartDate 2026-01-01 -EndDate 2026-03-31
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The campaigns' GUIDs
        $CampaignId,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns campaigns whose name contains this text
        $Name,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('hs_name', '-hs_name', 'createdAt', '-createdAt', 'updatedAt', '-updatedAt')]
        [string]
        #Sorts by name, createdAt or updatedAt, prefix with - for descending. By default by name.
        $Sort,
        [Parameter()]
        [string[]]
        #The properties to return, e.g hs_name, hs_start_date, hs_end_date, hs_campaign_status
        $Properties,
        [Parameter(ParameterSetName = 'Id')]
        [datetime]
        #The start of the period for asset metrics
        $StartDate,
        [Parameter(ParameterSetName = 'Id')]
        [datetime]
        #The end of the period for asset metrics
        $EndDate,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of campaigns to return
        $Limit = 0
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        if($CampaignId){ $CampaignId | ForEach-Object { $Ids.Add($_) } }
    }

    end {
        $Query = @{ properties = $Properties }
        if($StartDate){ $Query.startDate = $StartDate.ToString('yyyy-MM-dd') }
        if($EndDate){ $Query.endDate = $EndDate.ToString('yyyy-MM-dd') }
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$($Ids[0])" -Query $Query
        }elseif($Ids.Count){
            $Body = @{ inputs = @($Ids | ForEach-Object { @{ id = $_ } }) }
            (Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09/batch/read' -Method Post -Query $Query -Body $Body).results
        }else{
            $Query += @{ limit = 100; name = $Name; sort = $Sort }
            Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09' -Query $Query -Paginate -Limit $Limit
        }
    }
}
