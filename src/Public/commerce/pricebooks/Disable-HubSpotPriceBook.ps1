function Disable-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Deactivates a price book
    .DESCRIPTION
        Deactivates a price book.
    .OUTPUTS
        PSCustomObject. The price book.
    .EXAMPLE
        Disable-HubSpotPriceBook -Id 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/deactivate-price-book
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The price book ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("price book $Id", 'Deactivate')){
            Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$Id/deactivate" -Method Post
        }
    }
}
