---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Send-HubSpotConversationMessage
schema: 2.0.0
---

# Send-HubSpotConversationMessage

## SYNOPSIS
Sends a message or adds a comment to a conversation thread

## SYNTAX

### Message (Default)
```
Send-HubSpotConversationMessage [-ThreadId] <String> [-Text] <String> [-RichText <String>] -ChannelId <String>
 -ChannelAccountId <String> -SenderActorId <String> -Recipients <Object[]> [-Subject <String>]
 [-Attachments <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Comment
```
Send-HubSpotConversationMessage [-ThreadId] <String> [-Text] <String> [-RichText <String>] [-Comment]
 [-Attachments <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
-Comment adds an internal comment to the thread.
Otherwise the message is sent to the recipients, through a channel account, from a user's actor ID.
Recipients are hashtables with a deliveryIdentifier and recipientField, e.g @{ deliveryIdentifier = @{ type = 'HS_EMAIL_ADDRESS'; value = 'jane@example.com' }; recipientField = 'TO' }; to reply, use the sender of the thread's last incoming message, see Get-HubSpotConversationMessage.

## EXAMPLES

### EXAMPLE 1
```powershell
Send-HubSpotConversationMessage -ThreadId 7890 -Text 'Escalated to billing' -Comment
```

### EXAMPLE 2
```powershell
$Last = Get-HubSpotConversationMessage -ThreadId 7890 | Where-Object direction -eq INCOMING | Select-Object -Last 1
Send-HubSpotConversationMessage -ThreadId 7890 -Text 'Thanks, we are on it.' -ChannelId $Last.channelId -ChannelAccountId $Last.channelAccountId -SenderActorId A-12345 -Recipients @{ deliveryIdentifier = $Last.senders[0].deliveryIdentifier; recipientField = 'TO' }
```

## PARAMETERS

### -ThreadId
The thread ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Text
The plain text

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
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

### -Comment
Adds an internal comment instead

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Comment
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -ChannelId
The channel to send through, e.g the thread's originalChannelId

```yaml
Type: System.String
Parameter Sets: Message
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ChannelAccountId
The channel account to send from, e.g the thread's originalChannelAccountId

```yaml
Type: System.String
Parameter Sets: Message
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SenderActorId
The sending user's actor ID, e.g A-12345

```yaml
Type: System.String
Parameter Sets: Message
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Recipients
The recipients, each with a deliveryIdentifier and recipientField, e.g TO

```yaml
Type: System.Object[]
Parameter Sets: Message
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Subject
The subject, for email

```yaml
Type: System.String
Parameter Sets: Message
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Attachments
Attachments, e.g @{ type = 'FILE'; fileId = '123' }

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

PSCustomObject. The new message or comment.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

