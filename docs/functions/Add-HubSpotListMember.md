---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Add-HubSpotListMember
schema: 2.0.0
---

# Add-HubSpotListMember

## SYNOPSIS
Adds records to a MANUAL or SNAPSHOT list

## SYNTAX

### Record (Default)
```
Add-HubSpotListMember -ListId <String> -RecordId <String[]> [-RemoveRecordId <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### List
```
Add-HubSpotListMember -ListId <String> -SourceListId <String> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Adds records to a list, in one call for everything piped in.
-RemoveRecordId removes records in the same call.
-SourceListId adds every member of another list instead.

## EXAMPLES

### EXAMPLE 1
```powershell
Add-HubSpotListMember -ListId 12 -RecordId 51, 52
```

### EXAMPLE 2
```powershell
Search-HubSpotContact -Query 'example.com' | Add-HubSpotListMember -ListId 12
```

### EXAMPLE 3
```powershell
Add-HubSpotListMember -ListId 12 -RecordId 51 -RemoveRecordId 52
```

### EXAMPLE 4
```powershell
Add-HubSpotListMember -ListId 12 -SourceListId 9
```

## PARAMETERS

### -ListId
The list's ID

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

### -RecordId
The IDs of the records to add

```yaml
Type: System.String[]
Parameter Sets: Record
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -RemoveRecordId
The IDs of records to remove in the same call

```yaml
Type: System.String[]
Parameter Sets: Record
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SourceListId
The ID of a list whose members are added

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: True
Position: Named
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

PSCustomObject. recordsIdsAdded, recordIdsRemoved and recordIdsMissing (records that don't exist).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

