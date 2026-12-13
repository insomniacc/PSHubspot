function New-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Creates a price book
    .DESCRIPTION
        Creates a price book, add products to it with Add-HubSpotPriceBookItem and activate it with Enable-HubSpotPriceBook.
    .OUTPUTS
        PSCustomObject. The new price book.
    .EXAMPLE
        New-HubSpotPriceBook -Name 'Partner prices' -Currency USD,EUR -Description 'Prices for resellers'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/create-price-book
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The price book's name
        $Name,
        [Parameter(Mandatory)]
        [string[]]
        #The currency codes the price book supports, e.g USD
        $Currency,
        [Parameter()]
        [string]
        #The price book's description
        $Description,
        [Parameter()]
        [hashtable]
        #Custom property values
        $CustomProperties = @{}
    )

    $Body = @{ name = $Name; supportedCurrencies = @($Currency); customProperties = $CustomProperties }
    if($Description){ $Body.description = $Description }
    if($PSCmdlet.ShouldProcess("price book $Name", 'Create')){
        Invoke-HubSpotRestMethod -Uri 'commerce/price-books/2026-09/price-books' -Method Post -Body $Body
    }
}
