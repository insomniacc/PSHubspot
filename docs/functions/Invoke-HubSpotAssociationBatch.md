---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Invoke-HubSpotAssociationBatch
schema: 2.0.0
---

# Invoke-HubSpotAssociationBatch

## SYNOPSIS
Creates, reads or removes many associations between two object types in batches

## SYNTAX

```
Invoke-HubSpotAssociationBatch [-ObjectType] <String> [-ToObjectType] <String> [-Action] <String>
 [-Inputs] <Object[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sends the inputs in batches of 1000 (the most HubSpot accepts per call).
Inputs per action:
  Read:          a record ID, or a record from another command (e.g Get-HubSpotContact)
  CreateDefault: @{ from = @{ id = '51' }; to = @{ id = '1001' } }
  Create:        @{ from = @{ id = '51' }; to = @{ id = '1001' }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 1 }) }
  ArchiveLabels: as Create, removes only the given labels
  Archive:       @{ from = @{ id = '51' }; to = @(@{ id = '1001' }, @{ id = '1002' }) }, removes all associations with those records
Errors for individual inputs are written as non-terminating errors.
A record without associations is not an error for Read.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotContact -Limit 50 | Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action Read
```

### EXAMPLE 2
```powershell
Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action CreateDefault -Inputs @{ from = @{ id = '51' }; to = @{ id = '1001' } }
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

### -Action
The batch action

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

### -Inputs
The inputs, see the description for the shape each action expects

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 4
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

PSCustomObject. For Read, each record's 'from' ID and its associations in 'to'. For Create and CreateDefault, the associations created.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide)

