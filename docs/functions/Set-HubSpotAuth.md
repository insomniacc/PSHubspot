---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotAuth
schema: 2.0.0
---

# Set-HubSpotAuth

## SYNOPSIS
Sets HubSpot authentication for the current session.

## SYNTAX

### AccessToken (Default)
```
Set-HubSpotAuth -AccessToken <SecureString> [-DeveloperApiKey <SecureString>] [-MaxRetries <Int32>]
 [-WebCallTimeoutSeconds <Int32>] [-ProxyUri <String>] [-ProxyCredential <PSCredential>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### OAuth
```
Set-HubSpotAuth -ClientId <String> -ClientSecret <SecureString> [-RefreshToken <SecureString>]
 [-Scope <String[]>] [-DeveloperApiKey <SecureString>] [-MaxRetries <Int32>] [-WebCallTimeoutSeconds <Int32>]
 [-ProxyUri <String>] [-ProxyCredential <PSCredential>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### DeveloperApiKey
```
Set-HubSpotAuth -DeveloperApiKey <SecureString> [-MaxRetries <Int32>] [-WebCallTimeoutSeconds <Int32>]
 [-ProxyUri <String>] [-ProxyCredential <PSCredential>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### AuthObject
```
Set-HubSpotAuth -AuthObject <Object> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Applies module scope authentication for PSHubSpot, used by every other command.
-AccessToken takes a private app (legacy app) access token, a service key, or an OAuth access token obtained elsewhere.
-ClientId and -ClientSecret use an OAuth app: with -RefreshToken the refresh token grant, otherwise the client credentials grant.
Tokens are renewed automatically.
-DeveloperApiKey is only needed for app management APIs (e.g webhook subscriptions), it can be set alongside any of the above or on its own.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotAuth -AccessToken (Read-Host -AsSecureString -Prompt "Access token")
Uses a private app access token or service key
```

### EXAMPLE 2
```powershell
Set-HubSpotAuth -AccessToken (Get-Secret -Name HubSpotToken) -DeveloperApiKey (Get-Secret -Name HubSpotDevKey)
Uses secrets stored with Microsoft.PowerShell.SecretManagement, plus a developer API key for app management APIs
```

### EXAMPLE 3
```powershell
Set-HubSpotAuth -ClientId $ClientId -ClientSecret $ClientSecret -RefreshToken $RefreshToken
Uses an OAuth app, the access token is requested now and renewed automatically
```

### EXAMPLE 4
```powershell
Get-HubSpotAuth | Set-HubSpotAuth
Restores an authentication object, e.g in a new runspace
```

## PARAMETERS

### -AccessToken
A private app access token, service key or OAuth access token

```yaml
Type: System.Security.SecureString
Parameter Sets: AccessToken
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ClientId
OAuth app client ID

```yaml
Type: System.String
Parameter Sets: OAuth
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ClientSecret
OAuth app client secret

```yaml
Type: System.Security.SecureString
Parameter Sets: OAuth
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RefreshToken
OAuth refresh token, without it the client credentials grant is used

```yaml
Type: System.Security.SecureString
Parameter Sets: OAuth
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Scope
Scopes to request with the client credentials grant

```yaml
Type: System.String[]
Parameter Sets: OAuth
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -DeveloperApiKey
Developer API key, used by app management APIs (e.g webhooks)

```yaml
Type: System.Security.SecureString
Parameter Sets: AccessToken, OAuth
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

```yaml
Type: System.Security.SecureString
Parameter Sets: DeveloperApiKey
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaxRetries
How many times a rate limited (429) or transient failure (503, and for non POST calls 502, 504 and connection failures) is retried

```yaml
Type: System.Int32
Parameter Sets: AccessToken, OAuth, DeveloperApiKey
Aliases:

Required: False
Position: Named
Default value: 5
Accept pipeline input: False
Accept wildcard characters: False
```

### -WebCallTimeoutSeconds
Timeout for each web call in seconds, by default there is none

```yaml
Type: System.Int32
Parameter Sets: AccessToken, OAuth, DeveloperApiKey
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyUri
A proxy to use, including the port e.g http://proxy:8080.
By default the system proxy is used.

```yaml
Type: System.String
Parameter Sets: AccessToken, OAuth, DeveloperApiKey
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ProxyCredential
Credential for -ProxyUri, the current user's credentials are used without it

```yaml
Type: System.Management.Automation.PSCredential
Parameter Sets: AccessToken, OAuth, DeveloperApiKey
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AuthObject
An authentication object returned by Get-HubSpotAuth

```yaml
Type: System.Object
Parameter Sets: AuthObject
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview](https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview)

