---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotListIdMapping
schema: 2.0.0
---

# Get-HubSpotListIdMapping

## SYNOPSIS
Translates legacy list IDs to list IDs

## SYNTAX

```
Get-HubSpotListIdMapping [-LegacyListId] <String[]> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the current list ID of lists known by their legacy (v1 contact lists API) ID.

## EXAMPLES

### EXAMPLE 1
```powershell
(Get-HubSpotListIdMapping -LegacyListId 5, 6).legacyListIdsToIdsMapping
```

## PARAMETERS

### -LegacyListId
The legacy list IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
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

PSCustomObject. legacyListIdsToIdsMapping (legacyListId and listId) and missingLegacyListIds.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

