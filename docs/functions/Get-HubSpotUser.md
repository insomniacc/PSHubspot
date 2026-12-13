---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotUser
schema: 2.0.0
---

# Get-HubSpotUser

## SYNOPSIS
Retrieves the account's users

## SYNTAX

### List (Default)
```
Get-HubSpotUser [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotUser -UserId <String> [-IdProperty <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the users who can log in to the account, or one user by ID or, with -IdProperty EMAIL, by email address.
For CRM user records, see Get-HubSpotCrmUser; for record owners, Get-HubSpotOwner.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotUser
```

### EXAMPLE 2
```powershell
Get-HubSpotUser -UserId jane@example.com -IdProperty EMAIL
```

## PARAMETERS

### -UserId
The user's ID, or email address with -IdProperty EMAIL

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IdProperty
What -UserId holds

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

### -Limit
The maximum number of users to return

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

PSCustomObject. Users with id, email, roleIds, seatNames, primaryTeamId and superAdmin.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide](https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide)

