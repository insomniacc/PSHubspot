---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAssociationLimit
schema: 2.0.0
---

# Get-HubSpotAssociationLimit

## SYNOPSIS
Retrieves the limits set on how many records can be associated

## SYNTAX

### All (Default)
```
Get-HubSpotAssociationLimit [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Pair
```
Get-HubSpotAssociationLimit -ObjectType <String> -ToObjectType <String> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the configured limits (maximum associated records per association type) for every object type pair, or for one pair.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAssociationLimit
```

### EXAMPLE 2
```powershell
Get-HubSpotAssociationLimit -ObjectType contacts -ToObjectType companies
```

## PARAMETERS

### -ObjectType
The object type the associations are from, e.g contacts

```yaml
Type: System.String
Parameter Sets: Pair
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ToObjectType
The object type the associations are to, e.g companies

```yaml
Type: System.String
Parameter Sets: Pair
Aliases:

Required: True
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

PSCustomObject. category, typeId, userEnforcedMaxToObjectIds and label for each limit.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide)

