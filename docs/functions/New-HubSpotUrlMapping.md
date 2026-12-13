---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotUrlMapping
schema: 2.0.0
---

# New-HubSpotUrlMapping

## SYNOPSIS
Creates a URL mapping

## SYNTAX

```
New-HubSpotUrlMapping [-RoutePrefix] <String> [-Destination] <String> [-RedirectStyle <Int32>]
 [-Properties <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a URL mapping (a URL redirect, see New-HubSpotUrlRedirect).
-Properties sets other fields, e.g isPattern, precedence, note.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotUrlMapping -RoutePrefix '/old-pricing' -Destination '/pricing' -Properties @{ note = 'Pricing page moved' }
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
Other fields of the mapping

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

PSCustomObject. The mapping.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/create-url-mapping](https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/create-url-mapping)

