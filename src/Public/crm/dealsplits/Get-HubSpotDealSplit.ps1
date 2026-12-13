function Get-HubSpotDealSplit {
    <#
    .SYNOPSIS
        Retrieves how deals are split between owners
    .DESCRIPTION
        Returns the deal splits of deals, in one batch call for everything piped in.
    .OUTPUTS
        PSCustomObject. One per deal: id (the deal's ID) and splits (records with hs_deal_split_percentage and owner properties).
    .EXAMPLE
        Get-HubSpotDealSplit -DealId 123
    .EXAMPLE
        Search-HubSpotDeal -Query 'renewal' | Get-HubSpotDealSplit
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deal-splits/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The deals' IDs
        $DealId
    )

    begin {
        $Inputs = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        $DealId | ForEach-Object { $Inputs.Add(@{ id = $_ }) }
    }

    end {
        if($Inputs.Count){
            (Invoke-HubSpotRestMethod -Uri 'deal-splits/2026-09/batch/read' -Method Post -Body @{ inputs = $Inputs.ToArray() }).results
        }
    }
}
