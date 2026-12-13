---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Send-HubSpotMediaBridgeEvent
schema: 2.0.0
---

# Send-HubSpotMediaBridgeEvent

## SYNOPSIS
Records a contact's interaction with a media bridge app's media

## SYNTAX

### Played
```
Send-HubSpotMediaBridgeEvent -MediaType <String> -SessionId <String> -State <String> [-OccurredAt <DateTime>]
 [-Properties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Percent
```
Send-HubSpotMediaBridgeEvent -MediaType <String> -SessionId <String> -PlayedPercent <Int32>
 [-OccurredAt <DateTime>] [-Properties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### AttentionSpan
```
Send-HubSpotMediaBridgeEvent -MediaType <String> -SessionId <String> -RawData <Hashtable>
 [-OccurredAt <DateTime>] [-Properties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Records that media was played (-State), how much of it was played (-PlayedPercent), or an attention span (-RawData).
Identify the contact and media with -Properties, e.g contactId or contactUtk, and mediaBridgeId or externalId.
The media is a record of the app's media object type, created with the app's OAuth token, e.g New-HubSpotObject -ObjectType 1-123456 -Properties @{ hs_title = 'Demo'; hs_oembed_url = 'https://example.com/oembed?url=demo' } (the type ID comes from Get-HubSpotMediaBridgeObjectDefinition).
Uses the access token (HubSpot documents these endpoints for OAuth apps).

## EXAMPLES

### EXAMPLE 1
```powershell
Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -State STARTED -Properties @{ contactId = 101; mediaBridgeId = 2001 }
```

### EXAMPLE 2
```powershell
Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -PlayedPercent 50 -Properties @{ contactId = 101; mediaBridgeId = 2001 }
```

### EXAMPLE 3
```powershell
Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -RawData $PlayerData -Properties @{ contactId = 101; mediaBridgeId = 2001 }
Records an attention span from the player's raw data
```

## PARAMETERS

### -MediaType
The media type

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

### -SessionId
Identifies the viewing session, the same for every event of one play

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

### -State
Records that the media was started or viewed

```yaml
Type: System.String
Parameter Sets: Played
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PlayedPercent
Records the percentage of the media played

```yaml
Type: System.Int32
Parameter Sets: Percent
Aliases:

Required: True
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -RawData
Records an attention span from this raw data

```yaml
Type: System.Collections.Hashtable
Parameter Sets: AttentionSpan
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OccurredAt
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
Other fields of the event, e.g @{ contactId = 101; mediaBridgeId = 2001; pageUrl = 'https://www.example.com/video' }

```yaml
Type: System.Collections.Hashtable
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

PSCustomObject. The recorded event.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played](https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played)

[https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played-percent](https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played-percent)

[https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/attention-span](https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/attention-span)

