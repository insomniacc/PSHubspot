function New-HubSpotCampaignBudgetItem {
    <#
    .SYNOPSIS
        Adds a budget or spend item to a campaign
    .DESCRIPTION
        Adds a planned cost (budget item), or with -Spend an actual cost (spend item), to a campaign. Amounts are in the campaign's currency.
    .OUTPUTS
        PSCustomObject. The item.
    .EXAMPLE
        New-HubSpotCampaignBudgetItem -CampaignId $Guid -Name 'Paid social' -Amount 2500 -Order 1
    .EXAMPLE
        New-HubSpotCampaignBudgetItem -CampaignId $Guid -Name 'LinkedIn ads, March' -Amount 800 -Order 1 -Spend
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/budget/create-budget-item
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/spend/create-spend-item
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory)]
        [string]
        #The item's name
        $Name,
        [Parameter(Mandatory)]
        [double]
        #The amount
        $Amount,
        [Parameter(Mandatory)]
        [int]
        #The item's position in the list
        $Order,
        [Parameter()]
        [string]
        #The item's description
        $Description,
        [Parameter()]
        [switch]
        #Adds a spend item instead of a budget item
        $Spend
    )

    process {
        $Body = @{ name = $Name; amount = $Amount; order = $Order }
        if($Description){ $Body.description = $Description }
        $Kind = if($Spend){ 'spend' }else{ 'budget' }
        if($PSCmdlet.ShouldProcess("campaign $CampaignId", "Add $Kind item $Name")){
            Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$CampaignId/$Kind" -Method Post -Body $Body
        }
    }
}
