---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPaymentAccount
schema: 2.0.0
---

# Get-HubSpotPaymentAccount

## SYNOPSIS
Retrieves the status of the account's HubSpot payments account

## SYNTAX

```
Get-HubSpotPaymentAccount [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the status and general information of the HubSpot payments account.
HubSpot does not offer the scope of this API publicly, so it fails with MISSING_SCOPES unless HubSpot has granted it.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPaymentAccount
```

## PARAMETERS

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

PSCustomObject. The payments account's status and information.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-accounts/get-payment-account](https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-accounts/get-payment-account)

