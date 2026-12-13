---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Send-HubSpotCustomChannelMessage
schema: 2.0.0
---

# Send-HubSpotCustomChannelMessage

## SYNOPSIS
Publishes a message of a custom channel into HubSpot

## SYNTAX

```
Send-HubSpotCustomChannelMessage [-ChannelId] <String> -ChannelAccountId <String> -Direction <String>
 -Text <String> -Senders <Object[]> -Recipients <Object[]> [-RichText <String>] [-IntegrationThreadId <String>]
 [-Timestamp <DateTime>] [-Attachments <Object[]>] [-Properties <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Adds a message received by (INCOMING) or sent from (OUTGOING) a channel account to the account's inbox, threaded by -IntegrationThreadId or by delivery identifier, depending on the channel's threadingModel.
Senders and recipients are hashtables with a deliveryIdentifier and an optional name, e.g @{ name = 'Jane'; deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' } }.
Uses the access token of the app that owns the channel, installed in the account.

## EXAMPLES

### EXAMPLE 1
```powershell
$Customer = @{ name = 'Jane'; deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' } }
$Support = @{ deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550199' } }
Send-HubSpotCustomChannelMessage -ChannelId 4137455 -ChannelAccountId 4728149500 -Direction INCOMING -Text 'Where is my order?' -Senders $Customer -Recipients $Support -IntegrationThreadId 'conv-42'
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

### -ChannelAccountId
The channel account the message was received by or sent from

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

### -Direction
Whether the message was received or sent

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

### -Text
The plain text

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

### -Senders
Who sent the message

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Recipients
Who the message was sent to

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RichText
The text as HTML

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

### -IntegrationThreadId
The conversation's ID in the messaging service, for channels threaded by INTEGRATION_THREAD_ID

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

### -Timestamp
When the message was sent, by default now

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

### -Attachments
Attachments, e.g @{ type = 'FILE'; fileId = '123'; fileUsageType = 'IMAGE' }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other fields of the message, e.g @{ inReplyToId = 'abc'; integrationIdempotencyId = 'msg-1'; associateWithContactId = 101 }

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

PSCustomObject. The new message.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide)

