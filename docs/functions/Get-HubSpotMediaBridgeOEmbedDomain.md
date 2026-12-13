---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMediaBridgeOEmbedDomain
schema: 2.0.0
---

# Get-HubSpotMediaBridgeOEmbedDomain

## SYNOPSIS
Retrieves a media bridge app's oEmbed domains

## SYNTAX

```
Get-HubSpotMediaBridgeOEmbedDomain [-AppId] <String> [[-Id] <String>] [[-PortalId] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the oEmbed domains of the app, or one domain by ID.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMediaBridgeOEmbedDomain -AppId 123456
```

### EXAMPLE 2
```powershell
Get-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Id 158714075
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

### -Id
The oEmbed domain ID, by default all domains are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PortalId
Returns the domains of this HubSpot account only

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

PSCustomObject. id, appId, portalId (-1 for all accounts), endpoints (schemes, url, discovery), createdAt and updatedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/get-oembed-domain](https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/get-oembed-domain)

