---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Invoke-HubSpotObjectBatch
schema: 2.0.0
---

# Invoke-HubSpotObjectBatch

## SYNOPSIS
Creates, reads, updates, upserts or archives many CRM records in batches

## SYNTAX

```
Invoke-HubSpotObjectBatch [-ObjectType] <String> [-Action] <String> [-Inputs] <Object[]>
 [[-Properties] <String[]>] [[-PropertiesWithHistory] <String[]>] [[-IdProperty] <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sends the inputs in batches of 100 (the most HubSpot accepts per call).
Inputs per action (IDs can be given as plain strings for Read and Archive):
  Create:  @{ properties = @{...}; associations = @(...) }
  Read:    'id' or @{ id = '...' } (with -IdProperty, the unique property value)
  Update:  @{ id = '...'; properties = @{...} } (optionally idProperty)
  Upsert:  @{ id = '...'; idProperty = 'email'; properties = @{...} }
  Archive: 'id' or @{ id = '...' }
Errors for individual records in a batch are written as non-terminating errors.

## EXAMPLES

### EXAMPLE 1
```powershell
Invoke-HubSpotObjectBatch -ObjectType contacts -Action Create -Inputs @{ properties = @{ email = 'a@example.com' } }, @{ properties = @{ email = 'b@example.com' } }
```

### EXAMPLE 2
```powershell
'51','101' | Invoke-HubSpotObjectBatch -ObjectType contacts -Action Read -Properties email
```

### EXAMPLE 3
```powershell
Invoke-HubSpotObjectBatch -ObjectType contacts -Action Upsert -Inputs @{ id = 'a@example.com'; idProperty = 'email'; properties = @{ firstname = 'Ann' } }
```

## PARAMETERS

### -ObjectType
The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)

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

### -Action
The batch action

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

### -Inputs
The records, see the description for the shape each action expects

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Properties
Read only: properties to return

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PropertiesWithHistory
Read only: properties to return with their history of values

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IdProperty
Read only: a unique property the inputs refer to instead of record IDs, e.g email

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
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

PSCustomObject. The created, read, updated or upserted records (Archive returns nothing).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm)

