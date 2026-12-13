---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotOAuthToken
schema: 2.0.0
---

# Get-HubSpotOAuthToken

## SYNOPSIS
Retrieves an OAuth token's details

## SYNTAX

```
Get-HubSpotOAuthToken [[-Token] <SecureString>] [[-TokenType] <String>] [[-ClientId] <String>]
 [[-ClientSecret] <SecureString>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns whether an OAuth access or refresh token is valid, with its app, account, user, scopes and expiry.
By default it checks the session's OAuth access token, using the session's app credentials.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotOAuthToken
```

### EXAMPLE 2
```powershell
Get-HubSpotOAuthToken -Token $RefreshToken -TokenType refresh_token -ClientId $ClientId -ClientSecret $ClientSecret
```

## PARAMETERS

### -Token
The token, by default the session's OAuth access token

```yaml
Type: System.Security.SecureString
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -TokenType
The kind of token

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: Access_token
Accept pipeline input: False
Accept wildcard characters: False
```

### -ClientId
The app's client ID, by default the session's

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

### -ClientSecret
The app's client secret, by default the session's

```yaml
Type: System.Security.SecureString
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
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

PSCustomObject. The token's details.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/authentication/oauth-tokens/token-introspect](https://developers.hubspot.com/docs/api-reference/latest/authentication/oauth-tokens/token-introspect)

