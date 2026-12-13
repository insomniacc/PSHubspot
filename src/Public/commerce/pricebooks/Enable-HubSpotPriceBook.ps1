function Enable-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Activates a price book
    .DESCRIPTION
        Activates a price book.
    .OUTPUTS
        PSCustomObject. The price book.
    .EXAMPLE
        Enable-HubSpotPriceBook -Id 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/activate-price-book
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The price book ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("price book $Id", 'Activate')){
            Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$Id/activate" -Method Post
        }
    }
}
