function Copy-HubSpotCampaign {
    <#
    .SYNOPSIS
        Clones a marketing campaign
    .DESCRIPTION
        Creates a copy of a campaign with its own GUID. Its assets are copied in the background: Get-HubSpotCampaignCloneStatus shows the progress.
        -Assets picks the assets to copy, by asset type (see Get-HubSpotCampaignAssetType -Cloneable); the switches copy the campaign's tasks, tracking URLs and planning board items.
    .OUTPUTS
        PSCustomObject. The clone's GUID and status.
    .EXAMPLE
        Copy-HubSpotCampaign -CampaignId $Guid -Name 'Spring launch 2027' -Assets @{ MARKETING_EMAIL = @('123') } -Tasks
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/clone-campaign
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The GUID of the campaign to copy
        $CampaignId,
        [Parameter(Mandatory)]
        [string]
        #The copy's name
        $Name,
        [Parameter()]
        [hashtable]
        #The assets to copy: asset type = array of asset IDs
        $Assets = @{},
        [Parameter()]
        [switch]
        #Copies the campaign's tasks
        $Tasks,
        [Parameter()]
        [switch]
        #Copies the campaign's tracking URLs
        $TrackingUrls,
        [Parameter()]
        [switch]
        #Copies the planning board's draft nodes, connections (edges) and sticky notes
        $PlanningBoard,
        [Parameter()]
        [hashtable]
        #Other fields of the copy: startDate, endDate, notes, audience, currencyCode
        $Properties = @{}
    )

    process {
        $Body = $Properties.Clone()
        $Body += @{
            sourceCampaignGuid      = $CampaignId
            name                    = $Name
            assetsToClone           = $Assets
            shouldCloneTasks        = [bool]$Tasks
            shouldCloneTrackingUrls = [bool]$TrackingUrls
            shouldCloneDraftNodes   = [bool]$PlanningBoard
            shouldCloneEdges        = [bool]$PlanningBoard
            shouldCloneStickyNotes  = [bool]$PlanningBoard
        }
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", 'Clone')){
            Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09/clone' -Method Post -Body $Body
        }
    }
}
