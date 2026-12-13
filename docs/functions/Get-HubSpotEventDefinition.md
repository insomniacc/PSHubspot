---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotEventDefinition
schema: 2.0.0
---

# Get-HubSpotEventDefinition

## SYNOPSIS
Retrieves custom event definitions

## SYNTAX

### List (Default)
```
Get-HubSpotEventDefinition [-Search <String>] [-IncludeProperties] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Name
```
Get-HubSpotEventDefinition [-Name] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's custom event definitions, optionally searched by name, or one by name.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotEventDefinition
```

### EXAMPLE 2
```powershell
Get-HubSpotEventDefinition -Name signed_up
```

## PARAMETERS

### -Name
The event's name

```yaml
Type: System.String
Parameter Sets: Name
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Search
Returns the events whose name contains this text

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

### -IncludeProperties
Includes the events' properties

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

PSCustomObject. name, fullyQualifiedName (the event name to send events with), labels, description, primaryObjectId, properties...
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide](https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide)

