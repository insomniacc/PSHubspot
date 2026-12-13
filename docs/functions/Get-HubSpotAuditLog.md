---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAuditLog
schema: 2.0.0
---

# Get-HubSpotAuditLog

## SYNOPSIS
Retrieves the account's audit logs, logins or security activity

## SYNTAX

```
Get-HubSpotAuditLog [[-Type] <String>] [-UserId <Int64[]>] [-After <DateTime>] [-Before <DateTime>]
 [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns what users did in the account (Audit, Enterprise accounts), user logins (Login), or security related activity such as exports and permission changes (Security), newest first.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAuditLog -Type Login -Limit 20
```

### EXAMPLE 2
```powershell
Get-HubSpotAuditLog -Type Security -After (Get-Date).AddDays(-7) -UserId 123
```

## PARAMETERS

### -Type
Which log to return

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: Audit
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserId
Only returns entries of these users (one user for Login and Security)

```yaml
Type: System.Int64[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -After
Only returns entries after this time (Audit and Security)

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Before
Only returns entries before this time (Audit and Security)

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of entries to return

```yaml
Type: System.Int32
Parameter Sets: (All)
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

PSCustomObject. The log entries.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/audit-logs/guide](https://developers.hubspot.com/docs/api-reference/latest/account/audit-logs/guide)

