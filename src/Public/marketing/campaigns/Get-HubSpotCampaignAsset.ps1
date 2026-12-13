function Get-HubSpotCampaignAsset {
    <#
    .SYNOPSIS
        Retrieves a campaign's assets
    .DESCRIPTION
        Returns a campaign's assets of one type, with their metrics for a period when -StartDate and -EndDate are given.
    .OUTPUTS
        PSCustomObject. Assets with id, name and metrics.
    .EXAMPLE
        Get-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL -StartDate 2026-01-01 -EndDate 2026-03-31
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/get-assets
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory)]
        [string]
        #The asset type, see Get-HubSpotCampaignAssetType
        $AssetType,
        [Parameter()]
        [datetime]
        #The start of the period for metrics
        $StartDate,
        [Parameter()]
        [datetime]
        #The end of the period for metrics
        $EndDate
    )

    process {
        $Query = @{ limit = 100 }
        if($StartDate){ $Query.startDate = $StartDate.ToString('yyyy-MM-dd') }
        if($EndDate){ $Query.endDate = $EndDate.ToString('yyyy-MM-dd') }
        Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/assets/$AssetType" -Query $Query -Paginate
    }
}
