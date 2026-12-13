---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotWebhookJournalSubscription
schema: 2.0.0
---

# Set-HubSpotWebhookJournalSubscription

## SYNOPSIS
Creates or updates a subscription of an app's webhooks journal

## SYNTAX

```
Set-HubSpotWebhookJournalSubscription [-Type] <String> [-PortalId <String>] [-ObjectTypeId <String>]
 [-Actions <String[]>] [-ObjectIds <String[]>] [-Properties <String[]>] [-AssociatedObjectTypeIds <String[]>]
 [-ListIds <String[]>] [-EventTypeId <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Sets which events of an account are written to the journal.
HubSpot updates the subscription with the same type, object type and account, or creates one.
OBJECT subscriptions take -ObjectTypeId, -Actions, -ObjectIds and -Properties; ASSOCIATION ones -ObjectTypeId, -Actions, -ObjectIds and -AssociatedObjectTypeIds; LIST_MEMBERSHIP ones -Actions, -ListIds and -ObjectIds; GDPR_PRIVACY_DELETION ones -ObjectTypeId and -Actions; APP_LIFECYCLE_EVENT ones -EventTypeId and -Properties.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotWebhookJournalSubscription -Type OBJECT -PortalId 123456 -ObjectTypeId 0-1 -Actions CREATE, UPDATE -Properties email, lifecyclestage
Writes contact creations and changes to email or lifecycle stage to the journal
```

## PARAMETERS

### -Type
The subscription type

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

### -PortalId
The HubSpot account

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectTypeId
The object type ID, e.g 0-1 for contacts

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Actions
The actions to write to the journal

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectIds
Only these records, by default all

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The properties whose changes are written

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssociatedObjectTypeIds
The associated object types, for ASSOCIATION subscriptions

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListIds
The lists, for LIST_MEMBERSHIP subscriptions

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -EventTypeId
The app lifecycle event type, for APP_LIFECYCLE_EVENT subscriptions

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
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

PSCustomObject. The subscription.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide)

