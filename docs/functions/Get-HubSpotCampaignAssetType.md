---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCampaignAssetType
schema: 2.0.0
---

# Get-HubSpotCampaignAssetType

## SYNOPSIS
Retrieves the asset types campaigns can have

## SYNTAX

```
Get-HubSpotCampaignAssetType [-Cloneable] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the asset types that can be added to campaigns, or with -Cloneable those Copy-HubSpotCampaign can copy.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCampaignAssetType -Cloneable
```

## PARAMETERS

### -Cloneable
Returns the asset types that can be cloned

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

String. Asset types, e.g MARKETING_EMAIL or LANDING_PAGE.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/guide)

