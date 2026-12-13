function New-HubSpotExchangeRate {
    <#
    .SYNOPSIS
        Adds an exchange rate
    .DESCRIPTION
        Adds a rate converting a currency into the company currency, which also adds the currency to the account. A rate with a later -EffectiveAt replaces the current one from then.
        Several rates can be piped in with -InputObject, they are added in one batch call.
    .OUTPUTS
        PSCustomObject. The exchange rate, or the batch's results.
    .EXAMPLE
        New-HubSpotExchangeRate -FromCurrencyCode EUR -ConversionRate 0.86
    .EXAMPLE
        @{ fromCurrencyCode = 'EUR'; conversionRate = 0.86 }, @{ fromCurrencyCode = 'USD'; conversionRate = 0.79 } | New-HubSpotExchangeRate
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-exchange-rate
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Single')]
        [ValidatePattern('^[A-Za-z]{3}$')]
        [string]
        #The ISO 4217 code of the currency converted into the company currency
        $FromCurrencyCode,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [double]
        #How much of the company currency one unit of the currency is worth
        $ConversionRate,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #When the rate takes effect, by default now
        $EffectiveAt,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole rates, each with fromCurrencyCode, conversionRate and optionally effectiveAt
        $InputObject
    )

    begin {
        $Rates = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Rates.Add($_) }
        }else{
            $Rate = @{ fromCurrencyCode = $FromCurrencyCode.ToUpper(); conversionRate = $ConversionRate }
            if($EffectiveAt){ $Rate.effectiveAt = $EffectiveAt.ToUniversalTime().ToString('o') }
            $Rates.Add($Rate)
        }
    }

    end {
        if(-not $Rates.Count -or -not $PSCmdlet.ShouldProcess("$($Rates.Count) exchange rates", 'Add')){ return }
        if($Rates.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/exchange-rates' -Method Post -Body $Rates[0]
        }else{
            (Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/exchange-rates/batch/create' -Method Post -Body @{ inputs = $Rates.ToArray() }).results
        }
    }
}
