---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotEventType
schema: 2.0.0
---

# Get-HubSpotEventType

## SYNOPSIS
Lists the event types that can be retrieved

## SYNTAX

```
Get-HubSpotEventType [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the names of HubSpot's event types that Get-HubSpotEvent can return (a new custom event may not be listed: use its fullyQualifiedName).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotEventType | Where-Object { $_ -like '*email*' }
```

## PARAMETERS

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

String. The event type names.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/retrieve-events/get-event-types](https://developers.hubspot.com/docs/api-reference/latest/events/retrieve-events/get-event-types)

