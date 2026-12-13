---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotLimit
schema: 2.0.0
---

# Get-HubSpotLimit

## SYNOPSIS
Retrieves the account's CRM limits and usage

## SYNTAX

```
Get-HubSpotLimit [-Type] <String> [-FromObjectTypeId <String>] [-ToObjectTypeId <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a CRM limit and how much of it is used: records, pipelines, custom properties, custom object types, calculated properties,
association labels, or records near or at their association limit.
For AssociationRecords, give -FromObjectTypeId to see the object types it reaches the limit with, and -ToObjectTypeId too for samples of records.

## EXAMPLES

### EXAMPLE 1
```powershell
(Get-HubSpotLimit -Type Records).hubspotDefinedObjectTypes | Format-Table singularLabel, usage, limit
```

### EXAMPLE 2
```powershell
Get-HubSpotLimit -Type AssociationRecords -FromObjectTypeId 0-1 -ToObjectTypeId 0-2
```

## PARAMETERS

### -Type
The limit to return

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

### -FromObjectTypeId
For association limits, the object type ID they start from, e.g 0-1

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

### -ToObjectTypeId
For association limits, the object type ID they go to, e.g 0-2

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

PSCustomObject. The limit and usage.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/limits-tracking/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/limits-tracking/guide)

