---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSiteSearchIndex
schema: 2.0.0
---

# Get-HubSpotSiteSearchIndex

## SYNOPSIS
Retrieves what site search indexed for a page

## SYNTAX

```
Get-HubSpotSiteSearchIndex [-ContentId] <String> [-Type <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the fields site search indexed for a page, blog post or other content, to check why it is (or isn't) found.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSiteSearchIndex -ContentId 123456 -Type SITE_PAGE
```

## PARAMETERS

### -ContentId
The content's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Type
The content's type

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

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

PSCustomObject. The content's id, type and indexed fields.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/site-search/get-indexed-data](https://developers.hubspot.com/docs/api-reference/latest/cms/site-search/get-indexed-data)

