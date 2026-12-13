---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotUrlRedirect
schema: 2.0.0
---

# New-HubSpotUrlRedirect

## SYNOPSIS
Creates a URL redirect

## SYNTAX

```
New-HubSpotUrlRedirect [-RoutePrefix] <String> [-Destination] <String> [-RedirectStyle <Int32>]
 [-Properties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Redirects requests for -RoutePrefix to -Destination.
-Properties sets the matching options: isPattern, isMatchFullUrl, isMatchQueryString, isOnlyAfterNotFound, isProtocolAgnostic, isTrailingSlashOptional and precedence.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotUrlRedirect -RoutePrefix '/old-pricing' -Destination '/pricing'
```

### EXAMPLE 2
```powershell
New-HubSpotUrlRedirect -RoutePrefix '/blog/:slug' -Destination '/news/:slug' -Properties @{ isPattern = $true }
```

## PARAMETERS

### -RoutePrefix
The path or URL to redirect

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

### -Destination
Where requests are redirected to

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RedirectStyle
The HTTP status of the redirect, e.g 301 (permanent) or 302 (temporary)

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: 301
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Matching options, e.g @{ isPattern = $true; precedence = 1 }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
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

PSCustomObject. The redirect.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/create-url-redirect](https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/create-url-redirect)

