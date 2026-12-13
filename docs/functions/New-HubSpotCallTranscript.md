---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCallTranscript
schema: 2.0.0
---

# New-HubSpotCallTranscript

## SYNOPSIS
Adds a transcript to a call

## SYNTAX

```
New-HubSpotCallTranscript [-CallId] <Int64> [-Utterances] <Hashtable[]> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Uploads a call's transcript, as utterances: who spoke (speaker id, name, email), what they said and when (milliseconds from the start of the call).
Used by calling apps; needs an OAuth app.
The call must belong to the app: its hs_call_app_id is the app's ID and its hs_call_source is INTEGRATIONS_PLATFORM.

## EXAMPLES

### EXAMPLE 1
```powershell
$Utterances = @{ speaker = @{ id = '1'; name = 'Jane' }; text = 'Hello'; startTimeMillis = 0; endTimeMillis = 900 },
    @{ speaker = @{ id = '2'; name = 'Sam' }; text = 'Hi Jane'; startTimeMillis = 1000; endTimeMillis = 1800 }
New-HubSpotCallTranscript -CallId 123 -Utterances $Utterances
```

## PARAMETERS

### -CallId
The call engagement's ID

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
Default value: 0
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Utterances
The utterances, each with speaker, text, startTimeMillis, endTimeMillis and optionally languageCode

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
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

PSCustomObject. The transcript's ID.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/third-party-transcripts](https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/third-party-transcripts)

