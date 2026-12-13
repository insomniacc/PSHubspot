---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSequenceEnrollment
schema: 2.0.0
---

# Get-HubSpotSequenceEnrollment

## SYNOPSIS
Retrieves a contact's sequence enrollment

## SYNTAX

```
Get-HubSpotSequenceEnrollment [-ContactId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the sequence a contact is enrolled in.
HubSpot returns 404 for a contact that isn't enrolled.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotContact -Id 123 | Get-HubSpotSequenceEnrollment
```

## PARAMETERS

### -ContactId
The contact's ID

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

PSCustomObject. The enrollment, with id, sequenceId, sequenceName, enrolledBy, enrolledAt and toEmail.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/enrollment/retrieve-enrollment-details](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/enrollment/retrieve-enrollment-details)

