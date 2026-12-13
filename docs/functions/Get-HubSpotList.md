---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotList
schema: 2.0.0
---

# Get-HubSpotList

## SYNOPSIS
Retrieves or searches lists (segments)

## SYNTAX

### Search (Default)
```
Get-HubSpotList [[-Query] <String>] [-ObjectTypeId <String>] [-ProcessingType <String[]>]
 [-AdditionalProperties <String[]>] [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Name
```
Get-HubSpotList -ObjectTypeId <String> -Name <String> [-IncludeFilters] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotList -ListId <String[]> [-IncludeFilters] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Searches lists by name, object type and processing type, or returns lists by ID or by name.
Searches return list properties (e.g hs_list_size) but no filters; use -ListId or -Name with -IncludeFilters for a list's filters.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotList -Query 'newsletter' -ObjectTypeId 0-1
```

### EXAMPLE 2
```powershell
Get-HubSpotList -ListId 12, 13 -IncludeFilters
```

### EXAMPLE 3
```powershell
Get-HubSpotList -Name 'VIP customers' -ObjectTypeId 0-1
```

## PARAMETERS

### -Query
Text to find in list names, by default all lists are returned

```yaml
Type: System.String
Parameter Sets: Search
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectTypeId
The object type ID of the lists' records, e.g 0-1 for contacts or 0-2 for companies

```yaml
Type: System.String
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.String
Parameter Sets: Name
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProcessingType
Only returns lists with these processing types

```yaml
Type: System.String[]
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -AdditionalProperties
List properties to return besides hs_list_size, hs_last_record_added_at, hs_last_record_removed_at, hs_folder_name and hs_list_reference_count

```yaml
Type: System.String[]
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of lists to return

```yaml
Type: System.Int32
Parameter Sets: Search
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListId
The lists' IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
The list's exact name

```yaml
Type: System.String
Parameter Sets: Name
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludeFilters
Includes the lists' filter definitions

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Name, Id
Aliases:

Required: False
Position: Named
Default value: False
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

PSCustomObject. The lists, with listId, name, objectTypeId, processingType and, from searches, additionalProperties.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

