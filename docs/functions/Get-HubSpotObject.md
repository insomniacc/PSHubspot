---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotObject
schema: 2.0.0
---

# Get-HubSpotObject

## SYNOPSIS
Retrieves CRM records of any object type

## SYNTAX

### List (Default)
```
Get-HubSpotObject -ObjectType <String> [-Properties <String[]>] [-PropertiesWithHistory <String[]>]
 [-Associations <String[]>] [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotObject -ObjectType <String> -Id <String> [-IdProperty <String>] [-Properties <String[]>]
 [-PropertiesWithHistory <String[]>] [-Associations <String[]>] [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Gets a record by ID (or by a unique property with -IdProperty), or lists records of the object type, following pagination.
Object specific commands (e.g Get-HubSpotContact) use this as a template function.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotObject -ObjectType contacts -Limit 10 -Properties email,firstname
Returns 10 contacts with their email and first name
```

### EXAMPLE 2
```powershell
Get-HubSpotObject -ObjectType contacts -Id "maria@example.com" -IdProperty email
Returns a contact by its email address
```

### EXAMPLE 3
```powershell
Get-HubSpotObject -ObjectType "2-123456" -Id 42 -Associations contacts
Returns a custom object record and the IDs of its associated contacts
```

## PARAMETERS

### -ObjectType
The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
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

### -Archived
Returns archived (deleted) records only

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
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

PSCustomObject. The records, with the requested properties under 'properties'.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm](https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm)

