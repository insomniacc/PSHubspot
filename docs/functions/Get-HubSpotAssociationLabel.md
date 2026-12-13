---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAssociationLabel
schema: 2.0.0
---

# Get-HubSpotAssociationLabel

## SYNOPSIS
Retrieves the association types (labels) between two object types

## SYNTAX

```
Get-HubSpotAssociationLabel [-ObjectType] <String> [-ToObjectType] <String>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns HubSpot defined and custom association types from one object type to another.
The typeId and category are used by New-HubSpotAssociation.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies
```

## PARAMETERS

### -ObjectType
The object type the associations are from, e.g contacts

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

### -ToObjectType
The object type the associations are to, e.g companies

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

PSCustomObject. category, typeId and label (empty for the default, unlabelled type).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide)

