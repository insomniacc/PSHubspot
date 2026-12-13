function Set-HubSpotPaymentLink {
    <#
    .SYNOPSIS
        Updates a payment link
    .DESCRIPTION
        Updates the given settings of a payment link.
    .OUTPUTS
        PSCustomObject. The updated payment link.
    .EXAMPLE
        Set-HubSpotPaymentLink -Id 123456789 -State OFF
    .EXAMPLE
        Set-HubSpotPaymentLink -Id 123456789 -Properties @{ expirationSettings = @{ maxPurchases = 10 } }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/update-payment-link
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The payment link ID
        $Id,
        [Parameter()]
        [string]
        #The payment link's name
        $Name,
        [Parameter()]
        [ValidateSet('ON', 'OFF')]
        [string]
        #Whether the payment link accepts payments
        $State,
        [Parameter()]
        [hashtable]
        #Other settings, e.g @{ successUrl = 'https://example.com/thanks' }, expirationSettings needs expirationDate or maxPurchases
        $Properties = @{}
    )

    process {
        $Body = @{} + $Properties
        if($Name){ $Body.paymentLinkName = $Name }
        if($State){ $Body.state = $State }
        if($PSCmdlet.ShouldProcess("payment link $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "commerce/payment-links/2026-09/payment-links/$Id" -Method Patch -Body $Body
        }
    }
}
