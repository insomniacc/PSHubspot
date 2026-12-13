---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotConversationRecap
schema: 2.0.0
---

# Get-HubSpotConversationRecap

## SYNOPSIS
Retrieves the notetaker's recap of a meeting or call

## SYNTAX

```
Get-HubSpotConversationRecap [-ObjectTypeId] <String> [-ObjectId] <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the summary HubSpot's notetaker made of a recorded conversation.
Needs an OAuth app and an account with the notetaker.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotConversationRecap -ObjectTypeId 0-47 -ObjectId 123
Returns the recap of a meeting
```

## PARAMETERS

### -ObjectTypeId
The object type ID of the engagement, e.g 0-47 for meetings or 0-48 for calls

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

### -ObjectId
The engagement's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 2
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

PSCustomObject. The recap.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/meetings/notetaker/guide](https://developers.hubspot.com/docs/api-reference/latest/meetings/notetaker/guide)

