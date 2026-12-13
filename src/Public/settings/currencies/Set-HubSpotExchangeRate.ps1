function Set-HubSpotExchangeRate {
    <#
    .SYNOPSIS
        Updates an exchange rate
    .DESCRIPTION
        Changes an exchange rate's conversion rate or when it takes effect.
        Several rates can be piped in with -InputObject, they are updated in one batch call.
    .OUTPUTS
        PSCustomObject. The exchange rate, or the batch's results.
    .EXAMPLE
        Set-HubSpotExchangeRate -ExchangeRateId 123 -ConversionRate 0.87
    .EXAMPLE
        Get-HubSpotExchangeRate -Current | ForEach-Object { @{ id = $_.id; conversionRate = $_.conversionRate * 1.01 } } | Set-HubSpotExchangeRate
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/update-exchange-rate
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Single')]
        [Alias('id')]
        [string]
        #The exchange rate's ID
        $ExchangeRateId,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [double]
        #How much of the company currency one unit of the currency is worth
        $ConversionRate,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #When the rate takes effect
        $EffectiveAt,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole updates, each with id, conversionRate and optionally effectiveAt
        $InputObject
    )

    begin {
        $Rates = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Rates.Add($_) }
        }else{
            $Rate = @{ id = $ExchangeRateId; conversionRate = $ConversionRate }
            if($EffectiveAt){ $Rate.effectiveAt = $EffectiveAt.ToUniversalTime().ToString('o') }
            $Rates.Add($Rate)
        }
    }

    end {
        if(-not $Rates.Count -or -not $PSCmdlet.ShouldProcess("$($Rates.Count) exchange rates", 'Update')){ return }
        if($Rates.Count -eq 1){
            $Rate = $Rates[0].Clone()
            $Id = $Rate.id; $Rate.Remove('id')
            Invoke-HubSpotRestMethod -Uri "settings/currencies/2026-09/exchange-rates/$Id" -Method Patch -Body $Rate
        }else{
            (Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/exchange-rates/batch/update' -Method Post -Body @{ inputs = $Rates.ToArray() }).results
        }
    }
}
