---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotAssociation
schema: 2.0.0
---

# New-HubSpotAssociation

## SYNOPSIS
Associates two CRM records

## SYNTAX

```
New-HubSpotAssociation [-ObjectType] <String> [-Id] <String> [-ToObjectType] <String> [-ToId] <String>
 [[-AssociationTypeId] <Int32>] [[-AssociationCategory] <String>] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Without -AssociationTypeId the default (unlabelled) association is created.
With it, the association gets that label, see Get-HubSpotAssociationLabel for the type IDs.
For many records at once use Invoke-HubSpotAssociationBatch.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001
Creates the default association between a contact and a company
```

### EXAMPLE 2
```powershell
New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001 -AssociationTypeId 1
Makes the company the contact's primary company (HubSpot defined type 1)
```

### EXAMPLE 3
```powershell
New-HubSpotAssociation -ObjectType deals -Id 7 -ToObjectType contacts -ToId 51 -AssociationTypeId 42 -AssociationCategory USER_DEFINED
Associates with a custom label
```

## PARAMETERS

### -ObjectType
The object type of the record, e.g contacts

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

### -Id
The record ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ToObjectType
The object type of the record to associate with, e.g companies

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ToId
The ID of the record to associate with

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssociationTypeId
The association type (label) ID, from Get-HubSpotAssociationLabel

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssociationCategory
The category of -AssociationTypeId

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: HUBSPOT_DEFINED
Accept pipeline input: False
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

PSCustomObject. The association(s) between the records.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide)

