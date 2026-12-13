---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotSubscriptionStatus
schema: 2.0.0
---

# Set-HubSpotSubscriptionStatus

## SYNOPSIS
Subscribes or unsubscribes contacts from email subscription types

## SYNTAX

### Subscription (Default)
```
Set-HubSpotSubscriptionStatus [-EmailAddress] <String[]> -SubscriptionId <Int64> -Status <String>
 [-LegalBasis <String>] [-LegalBasisExplanation <String>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### All
```
Set-HubSpotSubscriptionStatus [-EmailAddress] <String[]> [-UnsubscribeFromAll] [-BusinessUnitId <Int64>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets contacts' status for one subscription type (see Get-HubSpotSubscriptionType), or with -UnsubscribeFromAll opts them out of all email.
A contact who opted out of all email can be resubscribed to a subscription type.
Contacts are updated in batches of 100.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotSubscriptionStatus -EmailAddress 'jane@example.com' -SubscriptionId 4402916476 -Status Subscribed -LegalBasis CONSENT_WITH_NOTICE -LegalBasisExplanation 'Signed up at our event'
```

### EXAMPLE 2
```powershell
'jane@example.com', 'john@example.com' | Set-HubSpotSubscriptionStatus -UnsubscribeFromAll
```

## PARAMETERS

### -EmailAddress
The contacts' email addresses

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: Email

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -SubscriptionId
The subscription type's ID

```yaml
Type: System.Int64
Parameter Sets: Subscription
Aliases:

Required: True
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Status
The status to set

```yaml
Type: System.String
Parameter Sets: Subscription
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LegalBasis
The legal basis for communicating with the contacts

```yaml
Type: System.String
Parameter Sets: Subscription
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LegalBasisExplanation
Why the legal basis applies

```yaml
Type: System.String
Parameter Sets: Subscription
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UnsubscribeFromAll
Opts the contacts out of all email

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: All
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -BusinessUnitId
The business unit to unsubscribe the contacts from (Business Units add-on)

```yaml
Type: System.Int64
Parameter Sets: All
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. The statuses that were set, with subscriberIdString, subscriptionId, status and setStatusSuccessReason.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/update-subscription](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/update-subscription)

