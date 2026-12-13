function Set-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Updates a price book
    .DESCRIPTION
        Updates the given fields of a price book, use Enable-HubSpotPriceBook and Disable-HubSpotPriceBook to change its status.
    .OUTPUTS
        PSCustomObject. The updated price book.
    .EXAMPLE
        Set-HubSpotPriceBook -Id 1490277048527 -Name 'Reseller prices' -Currency USD,EUR,GBP
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/update-price-book
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The price book ID
        $Id,
        [Parameter()]
        [string]
        #The price book's name
        $Name,
        [Parameter()]
        [string[]]
        #The currency codes the price book supports, replaces the current ones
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

    process {
        $Body = @{ customProperties = $CustomProperties }
        if($Name){ $Body.name = $Name }
        if($Currency){ $Body.supportedCurrencies = @($Currency) }
        if($PSBoundParameters.ContainsKey('Description')){ $Body.description = $Description }
        if($PSCmdlet.ShouldProcess("price book $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$Id" -Method Patch -Body $Body
        }
    }
}
