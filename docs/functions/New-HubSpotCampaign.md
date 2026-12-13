---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCampaign
schema: 2.0.0
---

# New-HubSpotCampaign

## SYNOPSIS
Creates marketing campaigns

## SYNTAX

### Single (Default)
```
New-HubSpotCampaign [-Name] <String> [-StartDate <DateTime>] [-EndDate <DateTime>] [-Properties <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotCampaign -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Creates a marketing campaign.
-Properties takes other campaign properties, such as hs_notes, hs_audience, hs_currency_code, hs_campaign_status or hs_utm.
Several campaigns can be piped in as property hashtables with -InputObject, they are created in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotCampaign -Name 'Spring launch' -StartDate 2026-03-01 -EndDate 2026-05-31 -Properties @{ hs_campaign_status = 'planned' }
```

### EXAMPLE 2
```powershell
@{ hs_name = 'Webinar series' }, @{ hs_name = 'Trade show' } | New-HubSpotCampaign
```

## PARAMETERS

### -Name
The campaign's name, unique in the account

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

### -StartDate
The campaign's start date

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -EndDate
The campaign's end date

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other campaign properties

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Campaigns' properties, each with at least hs_name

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

[https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/create-campaign](https://developers.hubspot.com/docs/api-reference/latest/marketing/campaigns/create-campaign)

