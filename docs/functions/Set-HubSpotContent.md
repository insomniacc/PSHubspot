---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotContent
schema: 2.0.0
---

# Set-HubSpotContent

## SYNOPSIS
Updates website pages, landing pages, blog posts, authors, tags or folders

## SYNTAX

### Single (Default)
```
Set-HubSpotContent [-Type] <String> [-Id] <String> [-Properties] <Hashtable> [-Draft]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Batch
```
Set-HubSpotContent [-Type] <String> -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Changes the given properties of CMS content.
-Draft changes only a page's or post's draft, to publish later with Publish-HubSpotContent.
Several items can be piped in with -InputObject (each with id), they are updated in one batch call.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotContent -Type SitePage -Id 537538297079 -Properties @{ htmlTitle = 'Pricing | Example' } -Draft
```

### EXAMPLE 2
```powershell
Get-HubSpotContent -Type BlogPost -Filter @{ state = 'PUBLISHED' } | ForEach-Object { @{ id = $_.id; archivedInDashboard = $true } } | Set-HubSpotContent -Type BlogPost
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
The item's ID

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The properties to change

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Draft
Changes only the draft of a page or post

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Several items' changes, each with id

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

