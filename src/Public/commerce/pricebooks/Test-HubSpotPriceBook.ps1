function Test-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Validates a price book
    .DESCRIPTION
        Checks a price book for problems that would stop it being used.
    .OUTPUTS
        PSCustomObject. isValid and errors.
    .EXAMPLE
        Test-HubSpotPriceBook -Id 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/validate-price-book
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The price book ID
        $Id
    )

    process {
        Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$Id/validate" -Method Post
    }
}
