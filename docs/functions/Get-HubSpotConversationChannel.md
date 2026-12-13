---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationChannel
schema: 2.0.0
---

# Get-HubSpotConversationChannel

## SYNOPSIS
Retrieves the conversation channels

## SYNTAX

```
Get-HubSpotConversationChannel [[-Id] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the channels messages can come through (e.g LIVE_CHAT, EMAIL, FORMS, custom channels), or one by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationChannel
```

## PARAMETERS

### -Id
The channel ID, by default all channels are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: channelId

Required: False
Position: 1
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

PSCustomObject. id and name.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

