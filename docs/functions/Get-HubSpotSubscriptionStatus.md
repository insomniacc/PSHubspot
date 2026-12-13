---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSubscriptionStatus
schema: 2.0.0
---

# Get-HubSpotSubscriptionStatus

## SYNOPSIS
Retrieves contacts' email subscription statuses

## SYNTAX

```
Get-HubSpotSubscriptionStatus [-EmailAddress] <String[]> [-UnsubscribedFromAll] [-BusinessUnitId <Int64>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns each contact's status for every subscription type (SUBSCRIBED, UNSUBSCRIBED or NOT_SPECIFIED), with the legal basis and its source.
-UnsubscribedFromAll instead returns whether the contacts have opted out of all email: only contacts that have are returned.
Contacts are read in batches of 100; an address HubSpot doesn't know is written as an error.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSubscriptionStatus -EmailAddress 'jane@example.com'
```

### EXAMPLE 2
```powershell
'jane@example.com', 'john@example.com' | Get-HubSpotSubscriptionStatus -UnsubscribedFromAll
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

### -UnsubscribedFromAll
Returns whether the contacts have opted out of all email instead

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

### -BusinessUnitId
The business unit to check (Business Units add-on)

```yaml
Type: System.Int64
Parameter Sets: (All)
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

PSCustomObject. Statuses with subscriberIdString, subscriptionId, subscriptionName, status, legalBasis, source and timestamp, or with -UnsubscribedFromAll, wideStatusType, status and timestamp.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/batch/get-subscriptions](https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/batch/get-subscriptions)

