---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotSequence
schema: 2.0.0
---

# New-HubSpotSequence

## SYNOPSIS
Creates a sales sequence

## SYNTAX

```
New-HubSpotSequence [-Name] <String> -Steps <Hashtable[]> -Settings <Hashtable> [-Dependencies <Hashtable[]>]
 [-EngagementTriggers <Hashtable>] [-FolderId <String>] [-Dynamic] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a sequence owned by the service account (service keys only).
Each step needs stepOrder, actionType (EMAIL, TASK, ADAPTIVE_CONTAINER or FINISH_ENROLLMENT), branchNumber, delayMillis, dynamic and variants.
Email steps use variants with an emailPattern (an email template's ID); other tasks have a taskPattern on the step.
HubSpot adds a FINISH_ENROLLMENT step at the end.
-Settings needs eligibleFollowUpDays, sellingStrategy, the send window and task minutes (minutes after midnight), individualTaskRemindersEnabled, useThreadedFollowUps and unenrollmentSettings.

## EXAMPLES

### EXAMPLE 1
```powershell
$Settings = @{
    eligibleFollowUpDays = 'BUSINESS_DAYS'; sellingStrategy = 'LEAD_BASED'; sendWindowStartMinute = 480; sendWindowEndMinute = 1080
    taskCreationMinute = 480; taskReminderMinute = 480; individualTaskRemindersEnabled = $false; useThreadedFollowUps = $false
    unenrollmentSettings = @{ emailSettings = @{ criteria = 'ALL'; sellingStrategy = 'LEAD_BASED' }; meetingSettings = @{ criteria = 'ALL'; sellingStrategy = 'LEAD_BASED' } }
}
$Step = @{ stepOrder = 0; actionType = 'TASK'; branchNumber = 0; delayMillis = 0; dynamic = $false; variants = @(); taskPattern = @{ taskType = 'CALL'; taskPriority = 'HIGH'; subject = 'Intro call' } }
New-HubSpotSequence -Name 'Follow up' -Steps $Step -Settings $Settings
```

## PARAMETERS

### -Name
The sequence's name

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

PSCustomObject. The sequence, with its steps and settings.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/create-sequence](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/create-sequence)

