---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotUrlMapping
schema: 2.0.0
---

# Get-HubSpotUrlMapping

## SYNOPSIS
Retrieves URL mappings

## SYNTAX

```
Get-HubSpotUrlMapping [[-MappingId] <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the account's URL mappings, or one by ID.
URL mappings are the URL redirects (see Get-HubSpotUrlRedirect) with more internal fields, e.g isActive, lastUsedAt and note.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotUrlMapping | Where-Object { -not $_.lastUsedAt }
```

## PARAMETERS

### -MappingId
The mapping's ID, by default all mappings are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. Mappings with id, routePrefix, destination, redirectStyle, isActive and their matching options.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/get-url-mappings](https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/get-url-mappings)

