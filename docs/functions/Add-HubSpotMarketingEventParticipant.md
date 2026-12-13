---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Add-HubSpotMarketingEventParticipant
schema: 2.0.0
---

# Add-HubSpotMarketingEventParticipant

## SYNOPSIS
Records contacts registering for, attending or cancelling a marketing event

## SYNTAX

### Id (Default)
```
Add-HubSpotMarketingEventParticipant -MarketingEventId <String> -State <String> [-ContactId <Int64[]>]
 [-Email <String[]>] [-Time <DateTime>] [-Properties <Hashtable>] [-ContactProperties <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### External
```
Add-HubSpotMarketingEventParticipant -ExternalEventId <String> -ExternalAccountId <String> -State <String>
 [-ContactId <Int64[]>] [-Email <String[]>] [-Time <DateTime>] [-Properties <Hashtable>]
 [-ContactProperties <Hashtable>] [-ExistingContactsOnly] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Records contacts' participation in a marketing event, by contact ID or by email.
Piped contacts are sent in one call.
By email, contacts that don't exist are created (-ContactProperties are used only for those); -ExistingContactsOnly uses HubSpot's older endpoint, which doesn't create contacts (events by external ID only).
For attend, -Properties can hold joinedAt and leftAt.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotContact -Id 123 | Add-HubSpotMarketingEventParticipant -MarketingEventId 456 -State register
```

### EXAMPLE 2
```powershell
Add-HubSpotMarketingEventParticipant -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1' -State attend -Email 'jane@example.com' -ContactProperties @{ firstname = 'Jane' }
```

## PARAMETERS

### -MarketingEventId
The event's ID (objectId)

```yaml
Type: System.String
Parameter Sets: Id
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExternalEventId
The event's ID in the external system

```yaml
Type: System.String
Parameter Sets: External
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExternalAccountId
The ID of the account in the external system

```yaml
Type: System.String
Parameter Sets: External
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
What the contacts did

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContactId
The contacts' IDs

```yaml
Type: System.Int64[]
Parameter Sets: (All)
Aliases: id, vid

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Email
The contacts' email addresses

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Time
When it happened, by default now

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: (Get-Date)
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Participation properties, e.g joinedAt and leftAt for attend

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContactProperties
Properties for contacts created by email

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExistingContactsOnly
Doesn't create contacts for unknown emails

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: External
Aliases:

Required: False
Position: Named
Default value: False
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

PSCustomObject. The recorded contacts.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

