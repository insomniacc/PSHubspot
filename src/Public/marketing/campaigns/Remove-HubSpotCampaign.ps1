function Remove-HubSpotCampaign {
    <#
    .SYNOPSIS
        Deletes marketing campaigns
    .DESCRIPTION
        Deletes marketing campaigns. Piped campaigns are deleted in one batch call.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotCampaign -Name 'Test' | Remove-HubSpotCampaign
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/delete-campaign
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The campaigns' GUIDs
        $CampaignId
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $CampaignId | Where-Object { $PSCmdlet.ShouldProcess("campaign $_", 'Delete') } | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if($Ids.Count -eq 1){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$($Ids[0])" -Method Delete
        }elseif($Ids.Count){
            $null = Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09/batch/archive' -Method Post -Body @{ inputs = @($Ids | ForEach-Object { @{ id = $_ } }) }
        }
    }
}
