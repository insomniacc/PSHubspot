---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Remove-HubSpotFeedbackSubmission
schema: 2.0.0
---

# Remove-HubSpotFeedbackSubmission

## SYNOPSIS
Archives (deletes) a record in HubSpot feedback submissions

## SYNTAX

### Archive (Default)
```
Remove-HubSpotFeedbackSubmission [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] -Id <String>
 [<CommonParameters>]
```

### GDPR
```
Remove-HubSpotFeedbackSubmission [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] -Id <String> [-GDPR]
 [-IdProperty <String>] [<CommonParameters>]
```

## DESCRIPTION
Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.

## EXAMPLES

### EXAMPLE 1
```powershell
Remove-HubSpotFeedbackSubmission -Id 123
```

## PARAMETERS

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

### -GDPR
Permanently deletes the record (GDPR delete) instead of archiving it

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: GDPR
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The record ID, or with -GDPR the value of the -IdProperty property

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
With -GDPR, a unique property to find the record by instead of its ID, e.g email

```yaml
Type: System.String
Parameter Sets: GDPR
Aliases:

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
Uses Remove-HubSpotObject as a template function, with -ObjectType feedback_submissions.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide)

