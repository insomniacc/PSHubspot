---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotInboundCall
schema: 2.0.0
---

# New-HubSpotInboundCall

## SYNOPSIS
Logs a call received by a calling app

## SYNTAX

```
New-HubSpotInboundCall [-ExternalCallId] <String> [-FromNumber] <String> [-ToNumber] <String>
 [-Status] <String> [-RecipientUserId] <Int64[]> [[-UserId] <Int64>] [[-StartedAt] <DateTime>]
 [[-DurationSeconds] <Int32>] [[-Properties] <Hashtable>] [-NoEngagement] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Tells HubSpot about an inbound call handled by a calling app, and optionally logs it as a call engagement.
Needs an OAuth app.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotInboundCall -ExternalCallId 'abc-1' -FromNumber '+441234567890' -ToNumber '+442071234567' -Status COMPLETED -RecipientUserId 123 -DurationSeconds 95
```

## PARAMETERS

### -ExternalCallId
The call's ID in the calling app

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

### -FromNumber
The caller's number in E.164 format, e.g +441234567890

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

### -ToNumber
The number called, in E.164 format

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Status
The call's final status

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RecipientUserId
The users the call may have been for

```yaml
Type: System.Int64[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserId
The user who answered the call

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -StartedAt
When the call started

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DurationSeconds
How long the call lasted

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Properties for the call engagement

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -NoEngagement
Does not log a call engagement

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

PSCustomObject. The result, including the call engagement when one was created.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/receive-incoming-calls](https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/receive-incoming-calls)

