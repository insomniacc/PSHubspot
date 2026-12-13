function Get-HubSpotCampaignAssetType {
    <#
    .SYNOPSIS
        Retrieves the asset types campaigns can have
    .DESCRIPTION
        Returns the asset types that can be added to campaigns, or with -Cloneable those Copy-HubSpotCampaign can copy.
    .OUTPUTS
        String. Asset types, e.g MARKETING_EMAIL or LANDING_PAGE.
    .EXAMPLE
        Get-HubSpotCampaignAssetType -Cloneable
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter()]
        [switch]
        #Returns the asset types that can be cloned
        $Cloneable
    )

    (Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$(if($Cloneable){ 'clone/' })asset-types").results
}
