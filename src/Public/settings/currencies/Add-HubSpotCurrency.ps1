function Add-HubSpotCurrency {
    <#
    .SYNOPSIS
        Adds a currency that uses HubSpot's central exchange rates
    .DESCRIPTION
        Adds a currency to the account, converted with HubSpot's central exchange rates instead of rates you maintain.
        Central exchange rates must be on (Get-HubSpotCurrency -Type CentralRates). To add a currency with your own rate, use New-HubSpotExchangeRate.
    .OUTPUTS
        PSCustomObject. The currency's exchange rate.
    .EXAMPLE
        Add-HubSpotCurrency -CurrencyCode EUR
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/central-fx-rates/create-multicurrency
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [ValidatePattern('^[A-Za-z]{3}$')]
        [string]
        #The ISO 4217 currency code
        $CurrencyCode
    )

    process {
        if($PSCmdlet.ShouldProcess($CurrencyCode, 'Add currency with central exchange rates')){
            Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/central-fx-rates/add-currency' -Method Post -Body @{ currencyCode = $CurrencyCode.ToUpper() }
        }
    }
}
