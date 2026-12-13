function Set-HubSpotPriceBookItem {
    <#
    .SYNOPSIS
        Updates price book items
    .DESCRIPTION
        Sets the prices and billing of price book items in one batch call.
        The price book must be inactive, see Disable-HubSpotPriceBook.
    .OUTPUTS
        PSCustomObject. The updated price book items.
    .EXAMPLE
        Set-HubSpotPriceBookItem -PriceBookId 1490277048527 -Id 1490303124701 -Price @{ USD = 49.99; EUR = 45 }
    .EXAMPLE
        Get-HubSpotPriceBookItem -PriceBookId 1490277048527 | Set-HubSpotPriceBookItem -PriceBookId 1490277048527 -BillingFrequency MONTHLY
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/price-books/items/batch/batch-update-price-book-items
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The price book ID
        $PriceBookId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string[]]
        #The item IDs
        $Id,
        [Parameter()]
        [hashtable]
        #The prices by currency code, e.g @{ USD = 49.99 }
        $Price,
        [Parameter()]
        [ValidateSet('WEEKLY', 'BIWEEKLY', 'MONTHLY', 'QUARTERLY', 'PER_SIX_MONTHS', 'ANNUALLY', 'PER_TWO_YEARS', 'PER_THREE_YEARS', 'PER_FOUR_YEARS', 'PER_FIVE_YEARS')]
        [string]
        #How often a recurring item is billed
        $BillingFrequency,
        [Parameter()]
        [string]
        #The term of a recurring item as an ISO 8601 duration, e.g P12M
        $BillingPeriod,
        [Parameter()]
        [hashtable]
        #Custom property values
        $CustomProperties = @{}
    )

    begin {
        $Properties = @{ customProperties = $CustomProperties }
        # HubSpot rejects numeric prices
        if($Price){ $Properties.pricing = @{ prices = @(foreach($Code in $Price.Keys){ @{ currencyCode = $Code; price = [string]$Price[$Code] } }) } }
        if($BillingFrequency){ $Properties.billingFrequency = $BillingFrequency }
        if($BillingPeriod){ $Properties.billingPeriod = $BillingPeriod }
        $Inputs = [System.Collections.Generic.List[hashtable]]::new()
    }
    process {
        foreach($ItemId in $Id){
            if($PSCmdlet.ShouldProcess("price book $PriceBookId item $ItemId", 'Update')){ $Inputs.Add(@{ id = $ItemId; properties = $Properties }) }
        }
    }
    end {
        if($Inputs.Count){
            (Invoke-HubSpotRestMethod -Uri "commerce/price-books/2026-09/price-books/$PriceBookId/items/batch/update" -Method Post -Body @{ inputs = $Inputs }).results
        }
    }
}
