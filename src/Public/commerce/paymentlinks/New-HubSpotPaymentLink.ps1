function New-HubSpotPaymentLink {
    <#
    .SYNOPSIS
        Creates a payment link
    .DESCRIPTION
        Creates a payment link for line items. Each line item is a hashtable with a mode:
        FROM_PRODUCT (with productId), CUSTOM (with name, quantity and lineItemCurrencyCode) or CLONE (with sourceLineItemId),
        and pricing: @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '25' }) }.
    .OUTPUTS
        PSCustomObject. The new payment link, paymentLinkUrl is the checkout page.
    .EXAMPLE
        $Item = @{ mode = 'FROM_PRODUCT'; productId = '464302997740'; quantity = 1; pricing = @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '25' }) } }
        New-HubSpotPaymentLink -Name 'Workshop ticket' -Currency USD -LineItem $Item
    .EXAMPLE
        New-HubSpotPaymentLink -Name 'Consulting' -Currency USD -LineItem $Item -Properties @{ successUrl = 'https://example.com/thanks'; collectShippingAddress = $true }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/create-payment-link
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The payment link's name
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The currency code, e.g USD
        $Currency,
        [Parameter(Mandatory)]
        [hashtable[]]
        #The line items, see the description
        $LineItem,
        [Parameter()]
        [ValidateSet('ON', 'OFF')]
        [string]
        #Whether the payment link accepts payments
        $State = 'ON',
        [Parameter()]
        [string[]]
        #The accepted payment methods, e.g CREDIT_OR_DEBIT_CARD, by default HubSpot chooses them
        $PaymentMethod = @(),
        [Parameter()]
        [hashtable]
        #Other settings of the payment link, e.g @{ successUrl = 'https://example.com/thanks' }
        $Properties = @{}
    )

    # Every setting is required, these are the defaults for the ones not given
    $Body = @{
        paymentLinkName = $Name; currencyCode = $Currency; lineItems = @($LineItem); state = $State; acceptedPaymentMethods = @($PaymentMethod)
        additionalFormFields = @(); feeObjectIds = @(); fees = @(); lineItemObjectIds = @(); taxObjectIds = @(); taxes = @()
        enableDefaultCheckoutFees = $false; includeEmailInSuccessRedirect = $false; isOneTimeUseEnabled = $false
    }
    foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] }
    if($PSCmdlet.ShouldProcess("payment link $Name", 'Create')){
        Invoke-HubSpotRestMethod -Uri 'commerce/payment-links/2026-09/payment-links' -Method Post -Body $Body
    }
}
