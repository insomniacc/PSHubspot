function Remove-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Deletes a price book
    .DESCRIPTION
        Deletes a price book, deleted price books are returned by Get-HubSpotPriceBook -Archived.
        The price book must be inactive, see Disable-HubSpotPriceBook.
    .EXAMPLE
        Remove-HubSpotPriceBook -Id 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/delete-price-book
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The price book ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("price book $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$Id" -Method Delete
        }
    }
}
