function Get-HubSpotCampaignBudget {
    <#
    .SYNOPSIS
        Retrieves a campaign's budget and spend
    .DESCRIPTION
        Returns a campaign's budget totals with its budget and spend items, or one budget item (-ItemId) or spend item (-ItemId with -Spend).
    .OUTPUTS
        PSCustomObject. The budget totals, or the item.
    .EXAMPLE
        Get-HubSpotCampaignBudget -CampaignId $Guid
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/get-budget-totals
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter()]
        [string]
        #The budget or spend item's ID
        $ItemId,
        [Parameter()]
        [switch]
        #-ItemId is a spend item
        $Spend
    )

    process {
        $Uri = "marketing/campaigns/2026-09/$CampaignId"
        if($ItemId){
            Invoke-HubSpotRestMethod -Uri "$Uri/$(if($Spend){ 'spend' }else{ 'budget' })/$ItemId"
        }else{
            Invoke-HubSpotRestMethod -Uri "$Uri/budget/totals"
        }
    }
}
