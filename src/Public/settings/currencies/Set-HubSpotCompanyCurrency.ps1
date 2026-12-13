function Set-HubSpotCompanyCurrency {
    <#
    .SYNOPSIS
        Sets the account's company currency
    .DESCRIPTION
        Sets the currency amounts are reported in. Exchange rates convert other currencies into it.
    .OUTPUTS
        PSCustomObject. The company currency.
    .EXAMPLE
        Set-HubSpotCompanyCurrency -CurrencyCode GBP
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/update-company-currency
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidatePattern('^[A-Za-z]{3}$')]
        [string]
        #The ISO 4217 currency code, see Get-HubSpotCurrency
        $CurrencyCode
    )

    if($PSCmdlet.ShouldProcess('company currency', "Set to $CurrencyCode")){
        Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/company-currency' -Method Put -Body @{ currencyCode = $CurrencyCode.ToUpper() }
    }
}
