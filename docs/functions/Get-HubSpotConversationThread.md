---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationThread
schema: 2.0.0
---

# Get-HubSpotConversationThread

## SYNOPSIS
Retrieves conversation threads

## SYNTAX

### List (Default)
```
Get-HubSpotConversationThread [-InboxId <String[]>] [-Status <String>] [-ContactId <String>]
 [-TicketId <String>] [-LatestMessageAfter <DateTime>] [-Sort <String[]>] [-Limit <Int32>]
 [-Association <String[]>] [-Property <String>] [-Archived] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotConversationThread [-Id] <String> [-Association <String[]>] [-Property <String>] [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns threads, optionally of some inboxes, a status, or associated with a contact or ticket, or one thread by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationThread -InboxId 948000000 -Status OPEN
```

### EXAMPLE 2
```powershell
Get-HubSpotConversationThread -ContactId 101 -Association TICKET
Returns a contact's threads that are associated with tickets
```

## PARAMETERS

### -Id
The thread ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: threadId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -InboxId
Returns the threads of these inboxes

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

### -Status
Returns the threads with this status

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContactId
Returns the threads of this contact (HubSpot refuses it with -InboxId)

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TicketId
Returns the threads of this ticket

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LatestMessageAfter
Returns the threads with a message after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Properties to sort by, e.g -latestMessageTimestamp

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
The maximum number of threads to return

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

### -Association
Returns only threads associated with these object types (TICKET)

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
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

### -Archived
Returns archived threads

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

PSCustomObject. id, status, inboxId, originalChannelId, originalChannelAccountId, associatedContactId, assignedTo, latestMessageTimestamp, threadAssociations, createdAt and closedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

