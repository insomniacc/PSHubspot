function Set-HubSpotDealSplit {
    <#
    .SYNOPSIS
        Splits a deal between owners
    .DESCRIPTION
        Creates or replaces a deal's splits. Each split has an ownerId and a percentage (0 to 1); the percentages must add up to 1.
    .OUTPUTS
        PSCustomObject. The deal's id and its splits.
    .EXAMPLE
        Set-HubSpotDealSplit -DealId 123 -Splits @{ ownerId = 111; percentage = 0.6 }, @{ ownerId = 222; percentage = 0.4 }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deal-splits/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long]
        #The deal's ID
        $DealId,
        [Parameter(Mandatory)]
        [hashtable[]]
        #The splits, each with ownerId and percentage
        $Splits
    )

    process {
        if($PSCmdlet.ShouldProcess("deal $DealId", 'Set splits')){
            (Invoke-HubSpotRestMethod -Uri 'deal-splits/2026-09/batch/upsert' -Method Post -Body @{ inputs = @(@{ id = $DealId; splits = @($Splits) }) }).results
        }
    }
}
