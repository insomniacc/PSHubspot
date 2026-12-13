---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Publish-HubSpotContent
schema: 2.0.0
---

# Publish-HubSpotContent

## SYNOPSIS
Publishes a page's or blog post's draft

## SYNTAX

```
Publish-HubSpotContent [-Type] <String> [-Id] <String> [-PublishDate <DateTime>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Pushes the draft of a live website page, landing page or blog post live, or with -PublishDate schedules it to be published then.
Content that has never been published only goes live through scheduling: use -PublishDate, e.g (Get-Date).AddSeconds(5).
A blog post needs a metaDescription and a featuredImage to be scheduled; it also goes live by setting its state, e.g Set-HubSpotContent -Type BlogPost -Id 123 -Properties @{ metaDescription = 'Summary'; state = 'PUBLISHED' }.

## EXAMPLES

### EXAMPLE 1
```powershell
Publish-HubSpotContent -Type SitePage -Id 537538297079
```

### EXAMPLE 2
```powershell
Publish-HubSpotContent -Type SitePage -Id 537538297079 -PublishDate (Get-Date).AddSeconds(5)
```

### EXAMPLE 3
```powershell
Publish-HubSpotContent -Type BlogPost -Id 123456 -PublishDate (Get-Date '2027-01-05 09:00')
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
The page's or post's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -PublishDate
When to publish, instead of pushing the draft live now

```yaml
Type: System.DateTime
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

None.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide)

