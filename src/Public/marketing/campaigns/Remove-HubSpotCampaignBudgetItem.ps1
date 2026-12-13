function Remove-HubSpotCampaignBudgetItem {
    <#
    .SYNOPSIS
        Deletes a campaign's budget or spend item
    .DESCRIPTION
        Deletes a budget item, or with -Spend a spend item, from a campaign.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotCampaignBudgetItem -CampaignId $Guid -ItemId 5 -Spend
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/delete-budget-item
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/delete-spend-item
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The item's ID
        $ItemId,
        [Parameter()]
        [switch]
        #Deletes a spend item instead of a budget item
        $Spend
    )

    process {
        $Kind = if($Spend){ 'spend' }else{ 'budget' }
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", "Delete $Kind item $ItemId")){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/$Kind/$ItemId" -Method Delete
        }
    }
}
