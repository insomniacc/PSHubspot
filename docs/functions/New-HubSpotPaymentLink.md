---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotPaymentLink
schema: 2.0.0
---

# New-HubSpotPaymentLink

## SYNOPSIS
Creates a payment link

## SYNTAX

```
New-HubSpotPaymentLink [-Name] <String> [-Currency] <String> [-LineItem] <Hashtable[]> [[-State] <String>]
 [[-PaymentMethod] <String[]>] [[-Properties] <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a payment link for line items.
Each line item is a hashtable with a mode:
FROM_PRODUCT (with productId), CUSTOM (with name, quantity and lineItemCurrencyCode) or CLONE (with sourceLineItemId),
and pricing: @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '25' }) }.

## EXAMPLES

### EXAMPLE 1
```powershell
$Item = @{ mode = 'FROM_PRODUCT'; productId = '464302997740'; quantity = 1; pricing = @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '25' }) } }
New-HubSpotPaymentLink -Name 'Workshop ticket' -Currency USD -LineItem $Item
```

### EXAMPLE 2
```powershell
New-HubSpotPaymentLink -Name 'Consulting' -Currency USD -LineItem $Item -Properties @{ successUrl = 'https://example.com/thanks'; collectShippingAddress = $true }
```

## PARAMETERS

### -Name
The payment link's name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Currency
The currency code, e.g USD

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LineItem
The line items, see the description

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
Whether the payment link accepts payments

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: ON
Accept pipeline input: False
Accept wildcard characters: False
```

### -PaymentMethod
The accepted payment methods, e.g CREDIT_OR_DEBIT_CARD, by default HubSpot chooses them

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other settings of the payment link, e.g @{ successUrl = 'https://example.com/thanks' }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProgressAction
Determines how PowerShell responds to progress updates (common parameter).

```yaml
Type: System.Management.Automation.ActionPreference
Parameter Sets: (All)
Aliases: proga

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

PSCustomObject. The new payment link, paymentLinkUrl is the checkout page.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/create-payment-link](https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/create-payment-link)

