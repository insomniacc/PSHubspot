---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotUser
schema: 2.0.0
---

# Set-HubSpotUser

## SYNOPSIS
Updates a user

## SYNTAX

```
Set-HubSpotUser [-UserId] <String> [[-IdProperty] <String>] [[-FirstName] <String>] [[-LastName] <String>]
 [[-RoleId] <String>] [[-PrimaryTeamId] <String>] [[-SecondaryTeamIds] <String[]>] [[-SeatNames] <String[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Changes a user's name, role, teams or seats.
Only the given settings change.
HubSpot refuses name changes for users who have not logged in yet or who are users of several accounts.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotUser -UserId 123 -PrimaryTeamId 12 -SecondaryTeamIds 13, 14
```

### EXAMPLE 2
```powershell
Set-HubSpotUser -UserId jane@example.com -IdProperty EMAIL -LastName Smith
```

## PARAMETERS

### -UserId
The user's ID, or email address with -IdProperty EMAIL

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
What -UserId holds

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FirstName
The user's first name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -LastName
The user's last name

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

### -RoleId
The ID of the user's role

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

### -PrimaryTeamId
The ID of the user's main team

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SecondaryTeamIds
The IDs of the user's additional teams

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -SeatNames
The paid seats the user has

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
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

PSCustomObject. The updated user.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide](https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide)

