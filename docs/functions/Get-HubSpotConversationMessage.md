---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationMessage
schema: 2.0.0
---

# Get-HubSpotConversationMessage

## SYNOPSIS
Retrieves the messages of a conversation thread

## SYNTAX

### List (Default)
```
Get-HubSpotConversationMessage [-ThreadId] <String> [-Sort <String[]>] [-Limit <Int32>] [-Archived]
 [-Property <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotConversationMessage [-ThreadId] <String> [-Id] <String> [-OriginalContent] [-Property <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a thread's messages and comments, or one message by ID.
-OriginalContent returns a message's original, unaltered text and rich text.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationMessage -ThreadId 7890
```

### EXAMPLE 2
```powershell
Get-HubSpotConversationThread -ContactId 101 | Get-HubSpotConversationMessage
```

### EXAMPLE 3
```powershell
Get-HubSpotConversationMessage -ThreadId 7890 -Id abc123 -OriginalContent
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

### -Id
The message ID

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

### -OriginalContent
Returns the message's original content

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Properties to sort by, e.g -createdAt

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

### -Limit
The maximum number of messages to return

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

### -Archived
Returns archived messages

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
A property to return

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

PSCustomObject. id, type, text, richText, senders, recipients, channelId, channelAccountId, direction, status, truncationStatus and createdAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

