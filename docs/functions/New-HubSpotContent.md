---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotContent
schema: 2.0.0
---

# New-HubSpotContent

## SYNOPSIS
Creates website pages, landing pages, blog posts, authors, tags or folders

## SYNTAX

### Single (Default)
```
New-HubSpotContent [-Type] <String> [-Properties] <Hashtable> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### Batch
```
New-HubSpotContent [-Type] <String> -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates CMS content from its properties, e.g a page's name, slug, templatePath, htmlTitle and layoutSections.
Pages and posts are created as drafts: publish them with Publish-HubSpotContent.
Blog posts need the blog's ID in contentGroupId.
Several items can be piped in with -InputObject, they are created in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotContent -Type SitePage -Properties @{ name = 'Pricing'; slug = 'pricing'; templatePath = 'my-theme/templates/page.html' }
```

### EXAMPLE 2
```powershell
'Product', 'News' | ForEach-Object { @{ name = $_ } } | New-HubSpotContent -Type BlogTag
```

## PARAMETERS

### -Type
The content type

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

### -Properties
The item's properties

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Several items' properties

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. The content.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide)

