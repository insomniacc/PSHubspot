---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Send-HubSpotEvent
schema: 2.0.0
---

# Send-HubSpotEvent

## SYNOPSIS
Sends custom event occurrences

## SYNTAX

```
Send-HubSpotEvent [-EventName] <String> [-ObjectId <String>] [-Email <String>] [-Utk <String>]
 [-Properties <Hashtable>] [-OccurredAt <DateTime>] [-Uuid <String>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Records custom events against records, given by ID, email address or tracking cookie (utk).
Piped events are sent in batches of 500.

## EXAMPLES

### EXAMPLE 1
```powershell
Send-HubSpotEvent -EventName pe123456_signed_up -Email jane@example.com -Properties @{ plan = 'pro' }
```

### EXAMPLE 2
```powershell
Import-Csv ./signups.csv | ForEach-Object { [PSCustomObject]@{ EventName = 'pe123456_signed_up'; ObjectId = $_.ContactId; OccurredAt = [datetime]$_.Date; Properties = @{ plan = $_.Plan } } } | Send-HubSpotEvent
Sends a file of past events in batches
```

## PARAMETERS

### -EventName
The event's fullyQualifiedName, e.g pe123456_signed_up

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

### -ObjectId
The ID of the record the event happened to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Email
The email address of the contact the event happened to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Utk
The HubSpot tracking cookie (hubspotutk) of the visitor the event happened to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Properties
The event's property values

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -OccurredAt
When the event happened, by default now

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Uuid
A unique ID, so the same event is not recorded twice

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/send-event-data/guide](https://developers.hubspot.com/docs/api-reference/latest/events/send-event-data/guide)

