---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotAppFeatureFlag
schema: 2.0.0
---

# Get-HubSpotAppFeatureFlag

## SYNOPSIS
Retrieves an app's feature flags

## SYNTAX

```
Get-HubSpotAppFeatureFlag [-AppId] <String> [[-FlagName] <String>] [-Account] [[-PortalId] <Int64>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the names of an app's feature flags, or one flag's default and override states.
With -Account, returns the flag's state in accounts: all accounts with a set state, or the given one.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotAppFeatureFlag -AppId 123456
```

### EXAMPLE 2
```powershell
Get-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -Account
```

## PARAMETERS

### -AppId
The app's ID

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

### -FlagName
The flag's name, by default all flag names are returned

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

### -Account
Returns the flag's state in accounts (needs -FlagName)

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

### -PortalId
With -Account, the account (portal) ID to return the state for

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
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

PSCustomObject. Flag names, a flag, or account flag states (portalId, flagState).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide](https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide)

