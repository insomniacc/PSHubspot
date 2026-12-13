---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotEventDefinitionProperty
schema: 2.0.0
---

# New-HubSpotEventDefinitionProperty

## SYNOPSIS
Adds a property to a custom event definition

## SYNTAX

```
New-HubSpotEventDefinitionProperty [-EventName] <String> -Label <String> -Type <String> [-Name <String>]
 [-Description <String>] [-Options <Object[]>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Adds a property that the custom event's occurrences can be sent with.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotEventDefinitionProperty -EventName signed_up -Label Seats -Name seats -Type number
```

### EXAMPLE 2
```powershell
New-HubSpotEventDefinitionProperty -EventName signed_up -Label Source -Type enumeration -Options @{ label = 'Web'; value = 'web'; displayOrder = 0; hidden = $false }
```

## PARAMETERS

### -EventName
The event's name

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

### -Label
The label shown in HubSpot

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
The data type, e.g string, number, enumeration or datetime

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The internal name, by default made from the label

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

### -Description
The description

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

### -Options
The options of an enumeration property, each with label, value, displayOrder and hidden

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

PSCustomObject. The new property.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/define-events/create-event-property](https://developers.hubspot.com/docs/api-reference/latest/events/define-events/create-event-property)

