---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotContentLanguage
schema: 2.0.0
---

# Set-HubSpotContentLanguage

## SYNOPSIS
Changes the languages of a language group, or its primary item

## SYNTAX

### Languages (Default)
```
Set-HubSpotContentLanguage [-Type] <String> -PrimaryId <String> -Languages <Hashtable>
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### Primary
```
Set-HubSpotContentLanguage [-Type] <String> -Id <String> [-MakePrimary] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets the language of each item in a language group, given as a hashtable of item IDs and languages with the group's -PrimaryId.
-MakePrimary instead makes the translation -Id the group's primary item.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotContentLanguage -Type SitePage -PrimaryId 537538297079 -Languages @{ '537538297079' = 'en-gb'; '537538298052' = 'fr-fr' }
```

### EXAMPLE 2
```powershell
Set-HubSpotContentLanguage -Type SitePage -Id 537538298052 -MakePrimary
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

### -PrimaryId
The language group's primary item

```yaml
Type: System.String
Parameter Sets: Languages
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Languages
The languages, by item ID

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Languages
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The translation to make primary

```yaml
Type: System.String
Parameter Sets: Primary
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MakePrimary
Makes -Id the language group's primary item

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Primary
Aliases:

Required: True
Position: Named
Default value: False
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

