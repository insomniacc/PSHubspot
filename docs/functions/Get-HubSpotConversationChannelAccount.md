---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationChannelAccount
schema: 2.0.0
---

# Get-HubSpotConversationChannelAccount

## SYNOPSIS
Retrieves the channel accounts connected to inboxes

## SYNTAX

### List (Default)
```
Get-HubSpotConversationChannelAccount [-ChannelId <String[]>] [-InboxId <String[]>] [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotConversationChannelAccount [-Id] <String> [-Archived] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the accounts (e.g an email address or a chat widget) connected to the account's inboxes, optionally of some channels or inboxes, or one by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationChannelAccount -InboxId 948000000
```

### EXAMPLE 2
```powershell
Get-HubSpotConversationChannelAccount -ChannelId 1002
Returns the connected email accounts
```

## PARAMETERS

### -Id
The channel account ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ChannelId
Returns the accounts of these channels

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

### -InboxId
Returns the accounts of these inboxes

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

PSCustomObject. id, name, channelId, inboxId, active, authorized, deliveryIdentifier, createdAt and archived.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

