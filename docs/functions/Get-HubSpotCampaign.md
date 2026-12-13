---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCampaign
schema: 2.0.0
---

# Get-HubSpotCampaign

## SYNOPSIS
Retrieves marketing campaigns

## SYNTAX

### List (Default)
```
Get-HubSpotCampaign [-Name <String>] [-Sort <String>] [-Properties <String[]>] [-Limit <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotCampaign -CampaignId <String[]> [-Properties <String[]>] [-StartDate <DateTime>]
 [-EndDate <DateTime>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns marketing campaigns, optionally filtered by name, or specific campaigns (several are read in one batch call).
For campaigns read by ID, -StartDate and -EndDate add the metrics of the campaign's assets for that period.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCampaign -Name 'spring' -Properties hs_name, hs_start_date -Sort -createdAt
```

### EXAMPLE 2
```powershell
Get-HubSpotCampaign -CampaignId $Guid -StartDate 2026-01-01 -EndDate 2026-03-31
```

## PARAMETERS

### -CampaignId
The campaigns' GUIDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
Only returns campaigns whose name contains this text

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Sorts by name, createdAt or updatedAt, prefix with - for descending.
By default by name.

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The properties to return, e.g hs_name, hs_start_date, hs_end_date, hs_campaign_status

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StartDate
The start of the period for asset metrics

```yaml
Type: System.DateTime
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EndDate
The end of the period for asset metrics

```yaml
Type: System.DateTime
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of campaigns to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 0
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

PSCustomObject. Campaigns with id and properties (and assets, by ID).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide)

