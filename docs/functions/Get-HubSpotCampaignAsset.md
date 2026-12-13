---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCampaignAsset
schema: 2.0.0
---

# Get-HubSpotCampaignAsset

## SYNOPSIS
Retrieves a campaign's assets

## SYNTAX

```
Get-HubSpotCampaignAsset [-CampaignId] <String> [-AssetType] <String> [[-StartDate] <DateTime>]
 [[-EndDate] <DateTime>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a campaign's assets of one type, with their metrics for a period when -StartDate and -EndDate are given.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL -StartDate 2026-01-01 -EndDate 2026-03-31
```

## PARAMETERS

### -CampaignId
The campaign's GUID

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

### -AssetType
The asset type, see Get-HubSpotCampaignAssetType

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -StartDate
The start of the period for metrics

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EndDate
The end of the period for metrics

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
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

PSCustomObject. Assets with id, name and metrics.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/get-assets](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/get-assets)

