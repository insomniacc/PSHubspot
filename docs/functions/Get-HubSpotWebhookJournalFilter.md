---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWebhookJournalFilter
schema: 2.0.0
---

# Get-HubSpotWebhookJournalFilter

## SYNOPSIS
Retrieves the filters of webhooks journal subscriptions

## SYNTAX

### Id
```
Get-HubSpotWebhookJournalFilter [-Id] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Subscription
```
Get-HubSpotWebhookJournalFilter -SubscriptionId <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the filters of a journal subscription, or one filter by ID.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotWebhookJournalFilter -SubscriptionId 123
```

## PARAMETERS

### -Id
The filter ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: filterId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SubscriptionId
Returns the filters of this subscription

```yaml
Type: System.String
Parameter Sets: Subscription
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. The filters.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide)

