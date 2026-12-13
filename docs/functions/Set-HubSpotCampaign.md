---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotCampaign
schema: 2.0.0
---

# Set-HubSpotCampaign

## SYNOPSIS
Updates marketing campaigns

## SYNTAX

### Single (Default)
```
Set-HubSpotCampaign [-CampaignId] <String> [-Properties] <Hashtable> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
Set-HubSpotCampaign -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Updates a marketing campaign's properties.
An empty string clears a property.
Several campaigns can be piped in with -InputObject (each with id and properties), they are updated in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotCampaign -CampaignId $Guid -Properties @{ hs_campaign_status = 'active'; hs_end_date = '2026-06-30' }
```

### EXAMPLE 2
```powershell
Get-HubSpotCampaign -Name 'Q1' | ForEach-Object { @{ id = $_.id; properties = @{ hs_campaign_status = 'completed' } } } | Set-HubSpotCampaign
```

## PARAMETERS

### -CampaignId
The campaign's GUID

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The properties to change

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Updates, each with id and properties

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. The campaign, or the batch's results.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/update-campaign](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/update-campaign)

