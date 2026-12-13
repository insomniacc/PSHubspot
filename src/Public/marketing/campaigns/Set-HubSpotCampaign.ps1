function Set-HubSpotCampaign {
    <#
    .SYNOPSIS
        Updates marketing campaigns
    .DESCRIPTION
        Updates a marketing campaign's properties. An empty string clears a property.
        Several campaigns can be piped in with -InputObject (each with id and properties), they are updated in one batch call.
    .OUTPUTS
        PSCustomObject. The campaign, or the batch's results.
    .EXAMPLE
        Set-HubSpotCampaign -CampaignId $Guid -Properties @{ hs_campaign_status = 'active'; hs_end_date = '2026-06-30' }
    .EXAMPLE
        Get-HubSpotCampaign -Name 'Q1' | ForEach-Object { @{ id = $_.id; properties = @{ hs_campaign_status = 'completed' } } } | Set-HubSpotCampaign
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/update-campaign
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Single')]
        [string]
        #The campaign's GUID
        $CampaignId,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [hashtable]
        #The properties to change
        $Properties,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Updates, each with id and properties
        $InputObject
    )

    begin {
        $Updates = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Updates.Add($_) }
        }else{
            $Updates.Add(@{ id = $CampaignId; properties = $Properties })
        }
    }

    end {
        if(-not $Updates.Count -or -not $PSCmdlet.ShouldProcess("$($Updates.Count) campaigns", 'Update')){ return }
        if($Updates.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "marketing/campaigns/2026-09/$($Updates[0].id)" -Method Patch -Body @{ properties = $Updates[0].properties }
        }else{
            (Invoke-HubSpotRestMethod -Uri 'marketing/campaigns/2026-09/batch/update' -Method Post -Body @{ inputs = $Updates.ToArray() }).results
        }
    }
}
