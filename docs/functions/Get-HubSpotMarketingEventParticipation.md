---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMarketingEventParticipation
schema: 2.0.0
---

# Get-HubSpotMarketingEventParticipation

## SYNOPSIS
Retrieves marketing event participation

## SYNTAX

### Id (Default)
```
Get-HubSpotMarketingEventParticipation -MarketingEventId <String> [-Breakdown] [-Contact <String>]
 [-State <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### External
```
Get-HubSpotMarketingEventParticipation -ExternalEventId <String> -ExternalAccountId <String> [-Breakdown]
 [-Contact <String>] [-State <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Contact
```
Get-HubSpotMarketingEventParticipation -ContactId <String> [-State <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns an event's participation counts (registered, attended, cancelled, no shows), or with -Breakdown each contact's participation,
optionally for one contact (-Contact) or state.
-ContactId alone returns a contact's participation in all events.
Counts are updated shortly after participation is recorded.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEventParticipation -MarketingEventId 456
```

### EXAMPLE 2
```powershell
Get-HubSpotMarketingEventParticipation -ContactId 'jane@example.com' -State ATTENDED
```

## PARAMETERS

### -MarketingEventId
The event's ID (objectId)

```yaml
Type: System.String
Parameter Sets: Id
Aliases: objectId

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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
Accept pipeline input: True (ByPropertyName)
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
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ContactId
A contact's ID or email, returns its participation in all events

```yaml
Type: System.String
Parameter Sets: Contact
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Breakdown
Returns each contact's participation instead of the counts

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Contact
With -Breakdown, only this contact (ID or email)

```yaml
Type: System.String
Parameter Sets: Id, External
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
Only participations in this state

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

PSCustomObject. The counts, or participations with their contact and event.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

