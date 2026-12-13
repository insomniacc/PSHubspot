---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMarketingEmailStatistic
schema: 2.0.0
---

# Get-HubSpotMarketingEmailStatistic

## SYNOPSIS
Retrieves marketing email statistics

## SYNTAX

```
Get-HubSpotMarketingEmailStatistic [-Start] <DateTime> [-End] <DateTime> [[-EmailId] <Int64[]>]
 [[-Interval] <String>] [[-Property] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the combined send statistics of marketing emails sent in a time span, or with -Interval the statistics per interval (e.g per day).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEmailStatistic -Start (Get-Date).AddDays(-30) -End (Get-Date)
```

### EXAMPLE 2
```powershell
Get-HubSpotMarketingEmailStatistic -EmailId 123 -Start (Get-Date).AddDays(-7) -End (Get-Date) -Interval DAY
```

## PARAMETERS

### -Start
The start of the time span

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -End
The end of the time span

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EmailId
Only includes these emails

```yaml
Type: System.Int64[]
Parameter Sets: (All)
Aliases: id

Required: False
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Interval
Returns the statistics per interval

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
Only returns this statistic (without -Interval)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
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

PSCustomObject. Aggregated statistics, or one result per interval.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/statistics/get-statistics](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/statistics/get-statistics)

