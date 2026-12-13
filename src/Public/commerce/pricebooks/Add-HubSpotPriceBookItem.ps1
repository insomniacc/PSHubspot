function Add-HubSpotPriceBookItem {
    <#
    .SYNOPSIS
        Adds products to a price book
    .DESCRIPTION
        Adds products to a price book in one batch call, set their prices with Set-HubSpotPriceBookItem.
        The price book must be inactive, see Disable-HubSpotPriceBook.
    .OUTPUTS
        PSCustomObject. The new price book items.
    .EXAMPLE
        Add-HubSpotPriceBookItem -PriceBookId 1490277048527 -ProductId 464302997740
    .EXAMPLE
        Get-HubSpotObject -ObjectType products | Select-Object -ExpandProperty id | Add-HubSpotPriceBookItem -PriceBookId 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-create-price-book-items
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The price book ID
        $PriceBookId,
        [Parameter(Mandatory, ValueFromPipeline)]
        [string[]]
        #The product IDs
        $ProductId
    )

    begin { $Inputs = [System.Collections.Generic.List[hashtable]]::new() }
    process {
        foreach($Product in $ProductId){
            if($PSCmdlet.ShouldProcess("price book $PriceBookId product $Product", 'Add')){ $Inputs.Add(@{ productId = $Product }) }
        }
    }
    end {
        if($Inputs.Count){
            (Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$PriceBookId/items/batch/create" -Method Post -Body @{ inputs = $Inputs }).results
        }
    }
}
