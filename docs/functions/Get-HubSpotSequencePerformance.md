---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSequencePerformance
schema: 2.0.0
---

# Get-HubSpotSequencePerformance

## SYNOPSIS
Retrieves a sales sequence's performance

## SYNTAX

```
Get-HubSpotSequencePerformance [-SequenceId] <String> [-Interval <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns a service account's sequence's totals (enrolled, opened, clicked, replied, meetings booked, revenue...), its company metrics, and figures per step and over time.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSequencePerformance -SequenceId 952896710 -Interval DAY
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

### -Interval
The timeline's interval, WEEK by default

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

PSCustomObject. sequenceId, summary, companyMetrics, steps, timeline and statusByStep.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/retrieve-performance](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/retrieve-performance)

