---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAccount
schema: 2.0.0
---

# Get-HubSpotAccount

## SYNOPSIS
Retrieves the account's details

## SYNTAX

```
Get-HubSpotAccount [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's ID (portalId), type, time zone, currencies, data hosting location and UI domain.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAccount
```

## PARAMETERS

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

PSCustomObject. The account's details.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/account-information/guide](https://developers.hubspot.com/docs/api-reference/latest/account/account-information/guide)

