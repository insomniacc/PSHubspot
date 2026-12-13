---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotWebhookJournalFilter
schema: 2.0.0
---

# Remove-HubSpotWebhookJournalFilter

## SYNOPSIS
Deletes a filter of a webhooks journal subscription

## SYNTAX

```
Remove-HubSpotWebhookJournalFilter [-Id] <String> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Deletes a journal subscription filter.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotWebhookJournalFilter -Id 456
```

## PARAMETERS

### -Id
The filter ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: filterId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide)

