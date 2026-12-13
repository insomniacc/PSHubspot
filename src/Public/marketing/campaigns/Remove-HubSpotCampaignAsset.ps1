function Remove-HubSpotCampaignAsset {
    <#
    .SYNOPSIS
        Removes an asset from a campaign
    .DESCRIPTION
        Removes an asset's association with a campaign. The asset itself is kept.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL -AssetId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/delete-asset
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
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", "Remove $AssetType $AssetId")){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/assets/$AssetType/$AssetId" -Method Delete
        }
    }
}
