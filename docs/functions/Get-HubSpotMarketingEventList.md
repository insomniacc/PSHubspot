---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMarketingEventList
schema: 2.0.0
---

# Get-HubSpotMarketingEventList

## SYNOPSIS
Retrieves the lists associated with a marketing event

## SYNTAX

### Id (Default)
```
Get-HubSpotMarketingEventList -MarketingEventId <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### External
```
Get-HubSpotMarketingEventList -ExternalEventId <String> -ExternalAccountId <String>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the lists associated with a marketing event, by its ID or external IDs.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEventList -MarketingEventId 456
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

PSCustomObject. Lists.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide)

