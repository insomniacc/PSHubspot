function Get-HubSpotCampaignCloneStatus {
    <#
    .SYNOPSIS
        Retrieves the progress of a campaign clone
    .DESCRIPTION
        Returns whether the assets of a campaign made by Copy-HubSpotCampaign have been copied.
    .OUTPUTS
        PSCustomObject. The clone's status.
    .EXAMPLE
        Copy-HubSpotCampaign -CampaignId $Guid -Name 'Copy' | Get-HubSpotCampaignCloneStatus
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/get-clone-status
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id', 'campaignGuid')]
        [string]
        #The GUID of the new campaign, returned by Copy-HubSpotCampaign
        $CampaignId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/clone/$CampaignId/status"
    }
}
