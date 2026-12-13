---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAssociation
schema: 2.0.0
---

# Get-HubSpotAssociation

## SYNOPSIS
Retrieves the records associated with a CRM record

## SYNTAX

```
Get-HubSpotAssociation [-ObjectType] <String> [-Id] <String> [-ToObjectType] <String> [[-Limit] <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the IDs of the records of -ToObjectType associated with a record, with the association types (labels) between them, following pagination.
For many records at once use Invoke-HubSpotAssociationBatch -Action Read.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies
```

### EXAMPLE 2
```powershell
Get-HubSpotDeal -Id 7 | Get-HubSpotAssociation -ObjectType deals -ToObjectType contacts | Get-HubSpotContact -Properties email
Returns the email address of every contact associated with deal 7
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
The object type of the associated records, e.g companies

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

### -Limit
The maximum number of associated records to return, 0 returns all

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: 0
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

PSCustomObject. toObjectId and associationTypes for each associated record.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide)

