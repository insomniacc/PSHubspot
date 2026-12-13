---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotTeam
schema: 2.0.0
---

# Get-HubSpotTeam

## SYNOPSIS
Retrieves teams

## SYNTAX

```
Get-HubSpotTeam [[-TeamId] <String>] [-IncludeUserIds] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the account's teams, or one team.
-IncludeUserIds adds the IDs of their members (from the users API).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotTeam
```

### EXAMPLE 2
```powershell
Get-HubSpotTeam -IncludeUserIds
```

## PARAMETERS

### -TeamId
The team's ID, by default all teams are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IncludeUserIds
Adds the IDs of each team's members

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

PSCustomObject. Teams with id, name and parentTeamId, or with -IncludeUserIds: id, name, userIds (members whose main team it is) and secondaryUserIds.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide](https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide)

