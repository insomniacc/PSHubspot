---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCustomChannelAccount
schema: 2.0.0
---

# Get-HubSpotCustomChannelAccount

## SYNOPSIS
Retrieves the accounts connected to a custom channel

## SYNTAX

### List (Default)
```
Get-HubSpotCustomChannelAccount [-ChannelId] <String> [-DeliveryIdentifierType <String[]>]
 [-DeliveryIdentifierValue <String[]>] [-Archived] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotCustomChannelAccount [-ChannelId] <String> [-Id] <String> [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the channel accounts of a custom channel in the account, optionally by delivery identifier, or one by ID.
Uses the access token of the app that owns the channel, installed in the account.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCustomChannelAccount -ChannelId 4137455
```

### EXAMPLE 2
```powershell
Get-HubSpotCustomChannelAccount -ChannelId 4137455 -DeliveryIdentifierType HS_PHONE_NUMBER -DeliveryIdentifierValue '+15555550100'
```

## PARAMETERS

### -ChannelId
The custom channel's ID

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

### -Id
The channel account ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DeliveryIdentifierType
Returns the accounts with these delivery identifier types

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DeliveryIdentifierValue
Returns the accounts with these delivery identifiers, e.g phone numbers

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Archived
Returns archived accounts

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

PSCustomObject. id, name, channelId, inboxId, active, authorized, deliveryIdentifier and createdAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide)

