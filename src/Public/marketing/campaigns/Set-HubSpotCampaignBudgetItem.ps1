function Set-HubSpotCampaignBudgetItem {
    <#
    .SYNOPSIS
        Replaces a campaign's budget or spend item
    .DESCRIPTION
        Replaces a budget item, or with -Spend a spend item: name, amount and order are all required, as HubSpot replaces the whole item.
    .OUTPUTS
        PSCustomObject. The item.
    .EXAMPLE
        Set-HubSpotCampaignBudgetItem -CampaignId $Guid -ItemId 5 -Name 'Paid social' -Amount 3000 -Order 1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/update-budget-item
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/update-spend-item
    #>
    [CmdletBinding(SupportsShouldProcess)]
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
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The item's name
        $Name,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [double]
        #The amount
        $Amount,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [int]
        #The item's position in the list
        $Order,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The item's description
        $Description,
        [Parameter()]
        [switch]
        #Replaces a spend item instead of a budget item
        $Spend
    )

    process {
        $Body = @{ name = $Name; amount = $Amount; order = $Order }
        if($Description){ $Body.description = $Description }
        $Kind = if($Spend){ 'spend' }else{ 'budget' }
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", "Replace $Kind item $ItemId")){
            Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/$Kind/$ItemId" -Method Put -Body $Body
        }
    }
}
