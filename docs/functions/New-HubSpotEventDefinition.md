---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotEventDefinition
schema: 2.0.0
---

# New-HubSpotEventDefinition

## SYNOPSIS
Creates a custom event definition

## SYNTAX

```
New-HubSpotEventDefinition [-Label] <String> [-Name <String>] [-PrimaryObject <String>] [-Description <String>]
 [-Properties <Object[]>] [-NoDefaultProperties] [-CustomMatching <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a custom event that can then be sent with Send-HubSpotEvent, using the fullyQualifiedName of the new definition.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotEventDefinition -Label 'Signed up' -Name signed_up -PrimaryObject CONTACT -Properties @{ label = 'Plan'; name = 'plan'; type = 'string' }
```

### EXAMPLE 2
```powershell
New-HubSpotEventDefinition -Label 'Order shipped' -PrimaryObject DEAL -CustomMatching @{ eventPropertyName = 'order_ref'; targetObjectPropertyName = 'order_reference' } -Properties @{ label = 'Order'; name = 'order_ref'; type = 'string' }
Associates the events with the deal whose order_reference, a unique property, matches the event's order_ref
```

## PARAMETERS

### -Label
The label shown in HubSpot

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

### -PrimaryObject
The object the events are associated with, e.g CONTACT, COMPANY, DEAL, TICKET or a custom object's ID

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

### -Properties
The event's properties, each with a label and type (string, number, enumeration, datetime), e.g @{ label = 'Plan'; name = 'plan'; type = 'string' }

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

### -NoDefaultProperties
Leaves out HubSpot's default event properties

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

### -CustomMatching
Matches the events to records by the value of a unique property instead of by ID, e.g @{ eventPropertyName = 'order_ref'; targetObjectPropertyName = 'order_reference' }

```yaml
Type: System.Collections.Hashtable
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

PSCustomObject. The new definition, including its fullyQualifiedName.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide](https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide)

