function Get-HubSpotPriceBook {
    <#
    .SYNOPSIS
        Retrieves price books
    .DESCRIPTION
        Returns all price books, or price books by ID.
    .OUTPUTS
        PSCustomObject. id, name, description, supportedCurrencies, status, customProperties, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotPriceBook
    .EXAMPLE
        Get-HubSpotPriceBook -Id 1490277048527
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The price book IDs
        $Id,
        [Parameter()]
        [switch]
        #Returns deleted price books
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of price books to return
        $Limit = 0
    )

    process {
        if($Id){
            foreach($PriceBookId in $Id){ Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$PriceBookId" -Query @{ archived = $Archived.IsPresent } }
        }else{
            Invoke-HubSpotRestMethod -Uri 'commerce/price-books/2026-09/price-books' -Query @{ archived = $Archived.IsPresent; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
