---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Search-HubSpotObject
schema: 2.0.0
---

# Search-HubSpotObject

## SYNOPSIS
Searches CRM records of any object type

## SYNTAX

```
Search-HubSpotObject [-ObjectType] <String> [[-Filter] <Object[]>] [[-FilterGroups] <Object[]>]
 [[-Query] <String>] [[-Sorts] <Object[]>] [[-Properties] <String[]>] [[-Limit] <Int32>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Searches records with filters, a text query and sorting, following pagination.
-Filter takes filters that must all match.
For OR conditions use -FilterGroups, a record matches if any group matches.
HubSpot returns at most 10,000 results for one search.
Object specific commands (e.g Search-HubSpotContact) use this as a template function.

## EXAMPLES

### EXAMPLE 1
```powershell
Search-HubSpotObject -ObjectType contacts -Filter @{ propertyName = 'email'; operator = 'CONTAINS_TOKEN'; value = '*@example.com' }
Returns contacts with an example.com email address
```

### EXAMPLE 2
```powershell
Search-HubSpotObject -ObjectType deals -Filter @{ propertyName = 'amount'; operator = 'GT'; value = 1000 } -Sorts @{ propertyName = 'amount'; direction = 'DESCENDING' } -Properties dealname,amount -Limit 5
Returns the five largest deals over 1000
```

### EXAMPLE 3
```powershell
Search-HubSpotObject -ObjectType contacts -Query "maria"
Searches the default text properties (e.g name, email, phone) for 'maria'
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

### -Filter
Filters that must all match, e.g @{ propertyName = 'firstname'; operator = 'EQ'; value = 'Maria' }.
Operators: EQ, NEQ, LT, LTE, GT, GTE, BETWEEN (value and highValue), IN, NOT_IN (values), HAS_PROPERTY, NOT_HAS_PROPERTY, CONTAINS_TOKEN, NOT_CONTAINS_TOKEN

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterGroups
Groups of filters, a record matches if all filters in any group match, e.g @{ filters = @(...) }, @{ filters = @(...) }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Query
Text to search for in the object's default searchable properties

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sorts
Sort order, e.g @{ propertyName = 'createdate'; direction = 'DESCENDING' }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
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
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of records to return, 0 returns all

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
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

PSCustomObject. The matching records.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/search-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/search-the-crm)

