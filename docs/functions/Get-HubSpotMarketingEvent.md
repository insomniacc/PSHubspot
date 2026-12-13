---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMarketingEvent
schema: 2.0.0
---

# Get-HubSpotMarketingEvent

## SYNOPSIS
Retrieves marketing events

## SYNTAX

### List (Default)
```
Get-HubSpotMarketingEvent [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotMarketingEvent -MarketingEventId <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Find
```
Get-HubSpotMarketingEvent -ExternalEventId <String> [-AppOnly] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### External
```
Get-HubSpotMarketingEvent -ExternalEventId <String> -ExternalAccountId <String>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's marketing events, or one event by its ID (objectId) or by the external IDs it was created with.
-ExternalEventId alone finds the events of any app with that external ID; add -AppOnly for only the calling app's events.
Events are found by external ID a few minutes after they are created.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEvent
```

### EXAMPLE 2
```powershell
Get-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-account-1'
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
Parameter Sets: Find
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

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
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -AppOnly
Only finds events of the calling app

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Find
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of events to return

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

PSCustomObject. Marketing events, or with -ExternalEventId alone their identifiers.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

