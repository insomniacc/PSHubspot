---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotListMember
schema: 2.0.0
---

# Get-HubSpotListMember

## SYNOPSIS
Retrieves the members of a list

## SYNTAX

```
Get-HubSpotListMember [-ListId] <String> [-JoinOrder] [[-Limit] <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the IDs of a list's records with when they joined, ordered by record ID or, with -JoinOrder, by when they joined.
Pipe them into the object commands to get the records, e.g Get-HubSpotContact.
HubSpot updates the join order a few seconds after records are added, so -JoinOrder can miss records that were just added.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotListMember -ListId 12 | Get-HubSpotContact -Properties email
```

### EXAMPLE 2
```powershell
Get-HubSpotListMember -ListId 12 -JoinOrder -Limit 10
```

## PARAMETERS

### -ListId
The list's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -JoinOrder
Orders members by when they joined the list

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
The maximum number of members to return

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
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

PSCustomObject. Members with recordId, membershipTimestamp and id (the record ID, for piping).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

