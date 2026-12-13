---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotWebhookJournalFilter
schema: 2.0.0
---

# New-HubSpotWebhookJournalFilter

## SYNOPSIS
Adds a filter to a webhooks journal subscription

## SYNTAX

```
New-HubSpotWebhookJournalFilter [-SubscriptionId] <String> -Conditions <Object[]>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Limits a journal subscription to the records matching all the conditions.
Conditions compare a CRM property, e.g @{ filterType = 'CRM_OBJECT_PROPERTY'; property = 'lifecyclestage'; operator = 'EQ'; value = 'customer' }.
Operators: EQ, N_EQ, LT, LTE, GT, GTE, CONTAINS, STARTS_WITH, ENDS_WITH, IN and NOT_IN (with values), IS_EMPTY and IS_NOT_EMPTY.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotWebhookJournalFilter -SubscriptionId 123 -Conditions @{ filterType = 'CRM_OBJECT_PROPERTY'; property = 'lifecyclestage'; operator = 'IN'; values = @('lead', 'customer') }
```

## PARAMETERS

### -SubscriptionId
The subscription ID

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

### -Conditions
The conditions, all of which must match

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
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

PSCustomObject. The new filter, including its id.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide)

