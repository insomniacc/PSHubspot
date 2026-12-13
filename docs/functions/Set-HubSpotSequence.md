---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotSequence
schema: 2.0.0
---

# Set-HubSpotSequence

## SYNOPSIS
Replaces a sales sequence

## SYNTAX

```
Set-HubSpotSequence [-SequenceId] <String> -Name <String> -Steps <Hashtable[]> -Settings <Hashtable>
 [-Dependencies <Hashtable[]>] [-EngagementTriggers <Hashtable>] [-FolderId <String>] [-Dynamic]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Replaces a service account's sequence with a whole new definition: name, steps and settings are all required, as for New-HubSpotSequence.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotSequence -SequenceId 952896710 -Name 'Follow up (v2)' -Steps $Steps -Settings $Settings
```

## PARAMETERS

### -SequenceId
The sequence's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The sequence's name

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

### -Steps
The sequence's steps

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Settings
The sequence's settings

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Dependencies
Steps that wait for others (branchNumber, dependencyType, reliesOnStepOrder, requiredByStepOrder)

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -EngagementTriggers
Enrollment triggers: numberOfOpens and numberOfClicks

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

### -FolderId
The folder to put the sequence in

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

### -Dynamic
Makes the sequence dynamic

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

PSCustomObject. The updated sequence.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/update-sequence](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/update-sequence)

