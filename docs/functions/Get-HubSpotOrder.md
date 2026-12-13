---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotOrder
schema: 2.0.0
---

# Get-HubSpotOrder

## SYNOPSIS
Retrieves orders from HubSpot

## SYNTAX

### List (Default)
```
Get-HubSpotOrder [-ProgressAction <ActionPreference>] [-Properties <String[]>]
 [-PropertiesWithHistory <String[]>] [-Associations <String[]>] [-Archived] [-Limit <Int32>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotOrder [-ProgressAction <ActionPreference>] -Id <String> [-IdProperty <String>]
 [-Properties <String[]>] [-PropertiesWithHistory <String[]>] [-Associations <String[]>] [-Archived]
 [<CommonParameters>]
```

## DESCRIPTION
Gets a record by ID (or by a unique property with -IdProperty), or lists all orders.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotOrder -Limit 10 -Properties hs_order_name
Returns 10 orders with the hs_order_name property
```

## PARAMETERS

### -Archived
Returns archived (deleted) records only

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Associations
Object types to return the IDs of associated records for, e.g contacts,companies

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The record ID, or the value of the -IdProperty property

```yaml
Type: System.String
Parameter Sets: Id
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
A unique property to find the record by instead of its ID, e.g email

```yaml
Type: System.String
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of records to return, 0 returns all

```yaml
Type: System.Int32
Parameter Sets: List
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

### -Properties
Properties to return, by default HubSpot returns a small set of default properties

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PropertiesWithHistory
Properties to return with their history of values

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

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

## NOTES
Uses Get-HubSpotObject as a template function, with -ObjectType orders.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide)

