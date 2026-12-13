---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotEventDefinition
schema: 2.0.0
---

# Set-HubSpotEventDefinition

## SYNOPSIS
Updates a custom event definition

## SYNTAX

```
Set-HubSpotEventDefinition [-Name] <String> [-Label <String>] [-Description <String>]
 [-HeaderTemplate <String>] [-DetailTemplate <String>] [-PropertyOrder <Object[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Changes the label, description or timeline templates of a custom event, or the order and labels of its properties.
Only the given settings change.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotEventDefinition -Name signed_up -Description 'A trial sign up'
```

### EXAMPLE 2
```powershell
Set-HubSpotEventDefinition -Name signed_up -PropertyOrder @{ name = 'plan'; displayOrder = 0 }, @{ name = 'seats'; displayOrder = 1 }
```

## PARAMETERS

### -Name
The event's name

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

### -Label
The label shown in HubSpot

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

### -HeaderTemplate
The template of the event's timeline header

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

### -DetailTemplate
The template of the event's timeline details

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

### -PropertyOrder
Property changes, each with the property name, e.g @{ name = 'plan'; displayOrder = 0; label = 'Plan' }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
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

PSCustomObject. The updated definition.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/define-events/update-event-definition](https://developers.hubspot.com/docs/api-reference/latest/events/define-events/update-event-definition)

