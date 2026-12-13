---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCampaignCloneStatus
schema: 2.0.0
---

# Get-HubSpotCampaignCloneStatus

## SYNOPSIS
Retrieves the progress of a campaign clone

## SYNTAX

```
Get-HubSpotCampaignCloneStatus [-CampaignId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns whether the assets of a campaign made by Copy-HubSpotCampaign have been copied.

## EXAMPLES

### EXAMPLE 1
```powershell
Copy-HubSpotCampaign -CampaignId $Guid -Name 'Copy' | Get-HubSpotCampaignCloneStatus
```

## PARAMETERS

### -CampaignId
The GUID of the new campaign, returned by Copy-HubSpotCampaign

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id, campaignGuid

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

PSCustomObject. The clone's status.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/get-clone-status](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/get-clone-status)

