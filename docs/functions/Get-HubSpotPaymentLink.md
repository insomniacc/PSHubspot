---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPaymentLink
schema: 2.0.0
---

# Get-HubSpotPaymentLink

## SYNOPSIS
Retrieves payment links

## SYNTAX

### List (Default)
```
Get-HubSpotPaymentLink [-Archived] [-CreatedAfter <DateTime>] [-CreatedBefore <DateTime>]
 [-UpdatedAfter <DateTime>] [-UpdatedBefore <DateTime>] [-Sort <String>] [-Limit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotPaymentLink [-Id] <String[]> [-Archived] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns all payment links, payment links created or updated in a time range, or payment links by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPaymentLink -CreatedAfter (Get-Date).AddDays(-7)
```

### EXAMPLE 2
```powershell
Get-HubSpotPaymentLink -Id 123456789
```

## PARAMETERS

### -Id
The payment link IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Archived
Returns deleted payment links

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CreatedAfter
Payment links created after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CreatedBefore
Payment links created before this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UpdatedAfter
Payment links updated after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UpdatedBefore
Payment links updated before this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
The field to sort by, prefix with - for descending order, e.g -createdAt

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of payment links to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. id, paymentLinkName, paymentLinkUrl, state, currencyCode, lineItems, acceptedPaymentMethods, completedPurchaseCount and the other settings of the payment link.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/guide](https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/guide)

