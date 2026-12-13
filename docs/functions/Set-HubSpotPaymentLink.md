---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotPaymentLink
schema: 2.0.0
---

# Set-HubSpotPaymentLink

## SYNOPSIS
Updates a payment link

## SYNTAX

```
Set-HubSpotPaymentLink [-Id] <String> [[-Name] <String>] [[-State] <String>] [[-Properties] <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Updates the given settings of a payment link.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotPaymentLink -Id 123456789 -State OFF
```

### EXAMPLE 2
```powershell
Set-HubSpotPaymentLink -Id 123456789 -Properties @{ expirationSettings = @{ maxPurchases = 10 } }
```

## PARAMETERS

### -Id
The payment link ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The payment link's name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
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
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other settings, e.g @{ successUrl = 'https://example.com/thanks' }, expirationSettings needs expirationDate or maxPurchases

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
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

PSCustomObject. The updated payment link.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/update-payment-link](https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/update-payment-link)

