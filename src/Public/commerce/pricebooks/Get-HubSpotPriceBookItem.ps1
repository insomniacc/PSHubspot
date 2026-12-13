function Get-HubSpotPriceBookItem {
    <#
    .SYNOPSIS
        Retrieves the items of a price book
    .DESCRIPTION
        Returns all items of a price book, or items by ID. Each item is a product with its prices in the price book.
    .OUTPUTS
        PSCustomObject. id, priceBookId, productId, name, sku, pricing (prices), billingFrequency, status, customProperties, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotPriceBookItem -PriceBookId 1490277048527
    .EXAMPLE
        Get-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/get-price-book-items
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The price book ID
        $PriceBookId,
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The item IDs
        $Id,
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns deleted items
        $Archived,
        [Parameter()]
        [string[]]
        #The custom properties to return
        $Property,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of items to return
        $Limit = 0
    )

    process {
        $Root = "commerce/price-books/2026-09/price-books/$PriceBookId/items"
        if($Id){
            foreach($ItemId in $Id){ Invoke-HubSpotRestMethod -Uri "$Root/$ItemId" -Query @{ archived = $Archived.IsPresent; properties = $Property } }
        }else{
            Invoke-HubSpotRestMethod -Uri $Root -Query @{ properties = $Property; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
