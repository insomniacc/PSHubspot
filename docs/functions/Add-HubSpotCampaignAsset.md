---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Add-HubSpotCampaignAsset
schema: 2.0.0
---

# Add-HubSpotCampaignAsset

## SYNOPSIS
Adds an asset to a campaign

## SYNTAX

```
Add-HubSpotCampaignAsset [-CampaignId] <String> [-AssetType] <String> [-AssetId] <String>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Associates an asset, such as a marketing email, form, landing page or static list, with a campaign.

## EXAMPLES

### EXAMPLE 1
```powershell
Add-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL -AssetId 123
```

### EXAMPLE 2
```powershell
Get-HubSpotMarketingEmail -Type BATCH_EMAIL | Add-HubSpotCampaignAsset -CampaignId $Guid -AssetType MARKETING_EMAIL
```

## PARAMETERS

### -CampaignId
The campaign's GUID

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

### -AssetId
The asset's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 3
Default value: None
Accept pipeline input: True (ByPropertyName)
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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/add-asset](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/assets/add-asset)

