function Remove-HubSpotPriceBookItem {
    <#
    .SYNOPSIS
        Removes items from a price book
    .DESCRIPTION
        Archives price book items in one batch call, the products themselves are kept.
        The price book must be inactive, see Disable-HubSpotPriceBook.
    .EXAMPLE
        Remove-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701
    .EXAMPLE
        Get-HubSpotPriceBookItem -PriceBookId 1490277048527 | Remove-HubSpotPriceBookItem -PriceBookId 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-archive-price-book-items
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The price book ID
        $PriceBookId,
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string[]]
        #The item IDs
        $Id
    )

    begin { $Ids = [System.Collections.Generic.List[string]]::new() }
    process {
        foreach($ItemId in $Id){
            if($PSCmdlet.ShouldProcess("price book $PriceBookId item $ItemId", 'Remove')){ $Ids.Add($ItemId) }
        }
    }
    end {
        if($Ids.Count){
            Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$PriceBookId/items/batch/archive" -Method Post -Body @{ inputs = @($Ids | ForEach-Object { @{ id = $_ } }) }
        }
    }
}
