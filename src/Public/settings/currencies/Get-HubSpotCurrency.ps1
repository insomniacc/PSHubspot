function Get-HubSpotCurrency {
    <#
    .SYNOPSIS
        Retrieves currency codes, the company currency or central exchange rate settings
    .DESCRIPTION
        Returns the currency codes HubSpot supports (Supported), the account's company currency (Company), whether central exchange rates are on (CentralRates),
        or the currencies central exchange rates can't be used with (CentralUnsupported).
        HubSpot answers 404 for Company until a company currency is set.
    .OUTPUTS
        PSCustomObject. Currencies with currencyCode and currencyName, the company currency, or the central exchange rate setting.
    .EXAMPLE
        Get-HubSpotCurrency | Where-Object currencyName -like '*euro*'
    .EXAMPLE
        Get-HubSpotCurrency -Type Company
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0)]
        [ValidateSet('Supported', 'Company', 'CentralRates', 'CentralUnsupported')]
        [string]
        #What to return
        $Type = 'Supported'
    )

    $Uri = @{
        Supported          = 'codes'
        Company            = 'company-currency'
        CentralRates       = 'central-fx-rates/information'
        CentralUnsupported = 'central-fx-rates/unsupported-currencies'
    }[$Type]
    $Response = Invoke-HubSpotRestMethod -Uri "settings/currencies/2026-09/$Uri"
    if($Type -in 'Supported', 'CentralUnsupported'){ $Response.results }else{ $Response }
}
