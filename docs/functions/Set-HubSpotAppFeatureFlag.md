---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotAppFeatureFlag
schema: 2.0.0
---

# Set-HubSpotAppFeatureFlag

## SYNOPSIS
Sets an app's feature flag

## SYNTAX

### Flag (Default)
```
Set-HubSpotAppFeatureFlag -AppId <String> -FlagName <String> -DefaultState <String> [-OverrideState <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Account
```
Set-HubSpotAppFeatureFlag -AppId <String> -FlagName <String> -PortalId <Int64[]> -State <String>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets a feature flag's default state (and optionally an override for every account), or with -PortalId its state in given accounts.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -DefaultState OFF
```

### EXAMPLE 2
```powershell
Set-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -PortalId 111, 222 -State ON
```

## PARAMETERS

### -AppId
The app's ID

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

### -FlagName
The flag's name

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

### -DefaultState
The flag's state in accounts without their own state

```yaml
Type: System.String
Parameter Sets: Flag
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OverrideState
A state for every account, overriding their own states

```yaml
Type: System.String
Parameter Sets: Flag
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PortalId
The account (portal) IDs to set the state in

```yaml
Type: System.Int64[]
Parameter Sets: Account
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -State
The flag's state in the accounts

```yaml
Type: System.String
Parameter Sets: Account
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

PSCustomObject. The flag, or the accounts' flag states.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide](https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide)

