---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotList
schema: 2.0.0
---

# New-HubSpotList

## SYNOPSIS
Creates a list (segment)

## SYNTAX

```
New-HubSpotList [-Name] <String> [-ObjectTypeId] <String> [-ProcessingType] <String>
 [[-FilterBranch] <Hashtable>] [[-FolderId] <String>] [[-Settings] <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a list of records.
MANUAL lists are filled with Add-HubSpotListMember, DYNAMIC lists keep their members in step with -FilterBranch,
SNAPSHOT lists are filled once from -FilterBranch and then managed manually.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotList -Name 'Event attendees' -ObjectTypeId 0-1 -ProcessingType MANUAL
```

### EXAMPLE 2
```powershell
$Filter = @{
    filterBranchType = 'OR'; filterBranchOperator = 'OR'; filters = @()
    filterBranches = @(@{
        filterBranchType = 'AND'; filterBranchOperator = 'AND'; filterBranches = @()
        filters = @(@{ filterType = 'PROPERTY'; property = 'lifecyclestage'; operation = @{ operationType = 'ENUMERATION'; operator = 'IS_ANY_OF'; values = @('customer') } })
    })
}
New-HubSpotList -Name 'Customers' -ObjectTypeId 0-1 -ProcessingType DYNAMIC -FilterBranch $Filter
```

## PARAMETERS

### -Name
The list's name, unique in the account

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

### -ObjectTypeId
The object type ID of the list's records, e.g 0-1 for contacts or 0-2 for companies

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

### -ProcessingType
How the list's members are managed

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

### -FilterBranch
The filters of a DYNAMIC or SNAPSHOT list: an OR branch holding AND branches, see the example

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FolderId
The ID of the folder to create the list in

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Settings
Other list settings sent as they are, e.g listPermissions, membershipSettings or customProperties

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: @{}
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

PSCustomObject. The new list.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide)

