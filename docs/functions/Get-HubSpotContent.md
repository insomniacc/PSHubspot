---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotContent
schema: 2.0.0
---

# Get-HubSpotContent

## SYNOPSIS
Retrieves website pages, landing pages, blog posts, authors, tags, folders or blogs

## SYNTAX

### List (Default)
```
Get-HubSpotContent [-Type] <String> [-Property <String[]>] [-Archived] [-Filter <Hashtable>] [-Sort <String[]>]
 [-CreatedAfter <DateTime>] [-UpdatedAfter <DateTime>] [-Limit <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotContent [-Type] <String> [-Id] <String[]> [-Draft] [-Property <String[]>] [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists CMS content of one type, or returns items by ID (several are read in one batch call).
-Draft returns a page's or post's draft instead.
-Filter adds HubSpot's property filters, e.g @{ name__icontains = 'pricing'; state = 'PUBLISHED' }.
Blog returns the blogs' settings.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotContent -Type SitePage -Filter @{ name__icontains = 'pricing' } -Property name, url
```

### EXAMPLE 2
```powershell
Get-HubSpotContent -Type BlogPost -Id 123456 -Draft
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

### -Id
The items' IDs

```yaml
Type: System.String[]
Parameter Sets: Id
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Draft
Returns the draft of a page or post

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Property
The properties to return, by default all

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Archived
Returns archived (deleted) content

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

### -Filter
Property filters, e.g @{ name__icontains = 'pricing' }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Properties to sort by, e.g -updatedAt for descending order

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CreatedAfter
Only returns content created after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UpdatedAfter
Only returns content updated after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of items to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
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

PSCustomObject. The content, e.g pages with id, name, slug, url, currentState, language, publishDate and their layout.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide)

[https://developers.hubspot.com/docs/api-reference/latest/cms/blogs/posts/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/blogs/posts/guide)

