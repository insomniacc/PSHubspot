---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCampaignReport
schema: 2.0.0
---

# Get-HubSpotCampaignReport

## SYNOPSIS
Retrieves a campaign's metrics, revenue or contacts

## SYNTAX

```
Get-HubSpotCampaignReport -CampaignId <String> [-Type] <String> [-ContactType <String>]
 [-AttributionModel <String>] [-StartDate <DateTime>] [-EndDate <DateTime>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a campaign's metrics (Metrics, e.g sessions and new contacts), its attributed revenue (Revenue, optionally by -AttributionModel),
or the IDs of the contacts it reached (Contacts, by -ContactType), for a period when -StartDate and -EndDate are given.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCampaignReport -CampaignId $Guid -Type Metrics -StartDate 2026-01-01 -EndDate 2026-03-31
```

## PARAMETERS

### -CampaignId
The campaign's GUID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Type
The report to return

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

### -ContactType
With Contacts, which contacts to return: first touch, last touch or influenced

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

### -AttributionModel
With Revenue, the attribution model (which ones are available depends on the subscription)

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

### -StartDate
The start of the period

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EndDate
The end of the period

```yaml
Type: System.DateTime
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

PSCustomObject. The metrics or revenue, or contact references with id.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-metrics](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-metrics)

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-revenue-report](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-revenue-report)

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-contact-ids](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/reports/get-contact-ids)

