---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotListMembership
schema: 2.0.0
---

# Get-HubSpotListMembership

## SYNOPSIS
Retrieves the lists records are members of

## SYNTAX

```
Get-HubSpotListMembership [-ObjectTypeId] <String> [-RecordId] <String[]> [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns, for each record, the lists it is a member of, in one batch call for everything piped in.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotListMembership -ObjectTypeId 0-1 -RecordId 51
```

### EXAMPLE 2
```powershell
Get-HubSpotContact -Limit 10 | Get-HubSpotListMembership -ObjectTypeId 0-1
```

## PARAMETERS

### -ObjectTypeId
The object type ID of the records, e.g 0-1 for contacts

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

### -RecordId
The records' IDs

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. One per record, with objectTypeId, recordId and recordListMemberships (listId, firstAddedTimestamp, lastAddedTimestamp).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

