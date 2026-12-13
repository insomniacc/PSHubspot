---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotConversationThread
schema: 2.0.0
---

# Set-HubSpotConversationThread

## SYNOPSIS
Updates a conversation thread

## SYNTAX

```
Set-HubSpotConversationThread [-Id] <String> [-Status <String>] [-AssigneeId <String>] [-Unassign] [-Restore]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Opens or closes a thread, assigns it to a user (by actor ID) or unassigns it, or restores an archived thread.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotConversationThread -Id 7890 -Status CLOSED
```

### EXAMPLE 2
```powershell
Get-HubSpotConversationThread -InboxId 948000000 -Status OPEN | Set-HubSpotConversationThread -AssigneeId A-12345
```

### EXAMPLE 3
```powershell
Set-HubSpotConversationThread -Id 7890 -Restore
```

## PARAMETERS

### -Id
The thread ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: threadId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Status
The new status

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

### -AssigneeId
Assigns the thread to this actor, e.g A-12345 for user 12345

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

### -Unassign
Removes the thread's assignee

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

### -Restore
Restores an archived thread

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

PSCustomObject. The updated thread.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

