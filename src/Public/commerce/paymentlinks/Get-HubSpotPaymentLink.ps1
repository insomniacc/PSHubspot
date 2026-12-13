function Get-HubSpotPaymentLink {
    <#
    .SYNOPSIS
        Retrieves payment links
    .DESCRIPTION
        Returns all payment links, payment links created or updated in a time range, or payment links by ID.
    .OUTPUTS
        PSCustomObject. id, paymentLinkName, paymentLinkUrl, state, currencyCode, lineItems, acceptedPaymentMethods, completedPurchaseCount and the other settings of the payment link.
    .EXAMPLE
        Get-HubSpotPaymentLink -CreatedAfter (Get-Date).AddDays(-7)
    .EXAMPLE
        Get-HubSpotPaymentLink -Id 123456789
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The payment link IDs
        $Id,
        [Parameter()]
        [switch]
        #Returns deleted payment links
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Payment links created after this time
        $CreatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Payment links created before this time
        $CreatedBefore,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Payment links updated after this time
        $UpdatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Payment links updated before this time
        $UpdatedBefore,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #The field to sort by, prefix with - for descending order, e.g -createdAt
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of payment links to return
        $Limit = 0
    )

    process {
        if($Id){
            foreach($LinkId in $Id){ Invoke-HubSpotRestMethod -Uri "commerce/payment-links/2026-09/payment-links/$LinkId" -Query @{ archived = $Archived.IsPresent } }
        }else{
            $Query = @{ archived = $Archived.IsPresent; sort = $Sort; limit = 100 }
            foreach($Name in 'CreatedAfter', 'CreatedBefore', 'UpdatedAfter', 'UpdatedBefore'){
                if($PSBoundParameters.ContainsKey($Name)){ $Query[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = ([DateTimeOffset]$PSBoundParameters[$Name]).ToUnixTimeMilliseconds() }
            }
            Invoke-HubSpotRestMethod -Uri 'commerce/payment-links/2026-09/payment-links' -Query $Query -Paginate -Limit $Limit
        }
    }
}
