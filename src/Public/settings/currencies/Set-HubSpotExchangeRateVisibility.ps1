function Set-HubSpotExchangeRateVisibility {
    <#
    .SYNOPSIS
        Shows or hides a currency pair in HubSpot
    .DESCRIPTION
        Sets whether a currency pair's exchange rates are shown in HubSpot's currency settings.
    .OUTPUTS
        None.
    .EXAMPLE
        Set-HubSpotExchangeRateVisibility -FromCurrencyCode EUR -ToCurrencyCode GBP -Visible $false
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/multicurrency/exchange-rates/create-update-visibility
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The ISO 4217 code of the currency converted from
        $FromCurrencyCode,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The ISO 4217 code of the currency converted to
        $ToCurrencyCode,
        [Parameter(Mandatory)]
        [bool]
        #Whether the pair is shown
        $Visible
    )

    process {
        if($PSCmdlet.ShouldProcess("$FromCurrencyCode to $ToCurrencyCode", $(if($Visible){ 'Show' }else{ 'Hide' }))){
            $Body = @{ fromCurrencyCode = $FromCurrencyCode.ToUpper(); toCurrencyCode = $ToCurrencyCode.ToUpper(); visibleInUI = $Visible }
            $null = Invoke-HubSpotRestMethod -Uri 'settings/currencies/2026-09/exchange-rates/update-visibility' -Method Post -Body $Body
        }
    }
}
