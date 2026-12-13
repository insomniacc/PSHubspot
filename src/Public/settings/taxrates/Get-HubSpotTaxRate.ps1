function Get-HubSpotTaxRate {
    <#
    .SYNOPSIS
        Retrieves tax rates
    .DESCRIPTION
        Returns the account's tax rate groups (set up in HubSpot's tax settings), or one tax rate group.
    .OUTPUTS
        PSCustomObject. Tax rate groups.
    .EXAMPLE
        Get-HubSpotTaxRate -Active
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/tax-rates/get-tax-rates
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The tax rate group's ID
        $TaxRateGroupId,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Only returns active tax rates
        $Active
    )

    process {
        if($TaxRateGroupId){
            Invoke-HubSpotRestMethod -Uri "tax-rates/2026-09/tax-rates/$TaxRateGroupId"
        }else{
            $Query = @{ limit = 100 }
            if($Active){ $Query.active = 'true' }
            Invoke-HubSpotRestMethod -Uri 'tax-rates/2026-09/tax-rates' -Query $Query -Paginate
        }
    }
}
