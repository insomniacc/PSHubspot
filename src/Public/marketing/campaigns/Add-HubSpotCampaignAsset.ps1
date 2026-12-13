function Add-HubSpotCampaignAsset {
    <#
    .SYNOPSIS
        Adds an asset to a campaign
    .DESCRIPTION
        Associates an asset, such as a marketing email, form, landing page or static list, with a campaign.
    .OUTPUTS
        None.
    .EXAMPLE
        Add-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL -AssetId 123
    .EXAMPLE
        Get-HubSpotMarketingEmail -Type BATCH_EMAIL | Add-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/add-asset
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory)]
        [string]
        #The asset type, see Get-HubSpotCampaignAssetType
        $AssetType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The asset's ID
        $AssetId
    )

    process {
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", "Add $AssetType $AssetId")){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/assets/$AssetType/$AssetId" -Method Put
        }
    }
}
