---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotOwner
schema: 2.0.0
---

# Get-HubSpotOwner

## SYNOPSIS
Retrieves owners

## SYNTAX

### List (Default)
```
Get-HubSpotOwner [-Email <String>] [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotOwner -Id <String> [-IdProperty <String>] [-Archived] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the users that can own records (hubspot_owner_id), or one owner by owner ID or user ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotOwner
```

### EXAMPLE 2
```powershell
Get-HubSpotOwner -Email jane@example.com
```

### EXAMPLE 3
```powershell
Get-HubSpotOwner -Id 12345 -IdProperty userId
```

## PARAMETERS

### -Id
The owner's ID, or user ID with -IdProperty userId

```yaml
Type: System.String
Parameter Sets: Id
Aliases: hubspot_owner_id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
What -Id holds, by default the owner ID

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

### -Email
Only returns the owner with this email address

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Archived
Returns archived (deactivated) owners instead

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
The maximum number of owners to return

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

PSCustomObject. Owners with id, email, firstName, lastName, userId and teams.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/owners/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/owners/guide)

