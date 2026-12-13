function Get-HubSpotExchangeRate {
    <#
    .SYNOPSIS
        Retrieves exchange rates
    .DESCRIPTION
        Returns the account's exchange rates, including past rates, optionally for one currency pair (-FromCurrencyCode with -ToCurrencyCode).
        -Current returns only the rates in use now, -ExchangeRateId specific rates (several are read in one batch call).
        With central exchange rates on, HubSpot's own rates are listed too (their IDs start with HID).
    .OUTPUTS
        PSCustomObject. Exchange rates with id, fromCurrencyCode, toCurrencyCode, conversionRate, effectiveAt and visibleInUI.
    .EXAMPLE
        Get-HubSpotExchangeRate -Current
    .EXAMPLE
        Get-HubSpotExchangeRate -FromCurrencyCode EUR -ToCurrencyCode GBP
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The exchange rates' IDs
        $ExchangeRateId,
        [Parameter(Mandatory, ParameterSetName = 'Current')]
        [switch]
        #Only returns the rates in use now
        $Current,
        [Parameter(Mandatory, ParameterSetName = 'Pair')]
        [string]
        #Only returns rates from this currency, with -ToCurrencyCode
        $FromCurrencyCode,
        [Parameter(Mandatory, ParameterSetName = 'Pair')]
        [string]
        #Only returns rates to this currency, with -FromCurrencyCode
        $ToCurrencyCode,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'Pair')]
        [int]
        #The maximum number of rates to return
        $Limit = 0
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        if($ExchangeRateId){ $ExchangeRateId | ForEach-Object { $Ids.Add($_) } }
    }

    end {
        $Base = 'settings/currencies/2026-09/exchange-rates'
        if($Current){
            (Invoke-HubSpotRestMethod -Uri "$Base/current").results
        }elseif($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "$Base/$($Ids[0])"
        }elseif($Ids.Count){
            (Invoke-HubSpotRestMethod -Uri "$Base/batch/read" -Method Post -Body @{ inputs = @($Ids | ForEach-Object { @{ id = $_ } }) }).results
        }else{
            $Query = @{ limit = 100; fromCurrencyCode = $FromCurrencyCode; toCurrencyCode = $ToCurrencyCode }
            Invoke-HubSpotRestMethod -Uri $Base -Query $Query -Paginate -Limit $Limit
        }
    }
}
