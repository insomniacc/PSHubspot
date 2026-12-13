---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationActor
schema: 2.0.0
---

# Get-HubSpotConversationActor

## SYNOPSIS
Retrieves the actors of conversations

## SYNTAX

```
Get-HubSpotConversationActor [-Id] <String[]> [-Property <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns who an actor ID (e.g A-12345 for user 12345, E-jane@example.com for an email address) belongs to.
Several IDs are read in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationActor -Id A-12345
```

### EXAMPLE 2
```powershell
(Get-HubSpotConversationThread -Id 7890).assignedTo | Get-HubSpotConversationActor
```

## PARAMETERS

### -Id
The actor IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: actorId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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

PSCustomObject. id, type, name, email and avatar.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide)

