---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Expand-HubSpotSourceCodeArchive
schema: 2.0.0
---

# Expand-HubSpotSourceCodeArchive

## SYNOPSIS
Extracts a zip file in the CMS developer file system

## SYNTAX

```
Expand-HubSpotSourceCodeArchive [-Path] <String> [-Wait] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Starts extracting a zip file already uploaded to the developer file system (see Set-HubSpotSourceCode).
Its contents are extracted to the top folder.
Extraction runs in the background: -Wait waits for it to finish, otherwise check it with Get-HubSpotSourceCodeExtraction.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotSourceCode -Path 'my-theme.zip' -File ./my-theme.zip
Expand-HubSpotSourceCodeArchive -Path 'my-theme.zip' -Wait
```

## PARAMETERS

### -Path
The zip file's path in the developer file system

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

### -Wait
Waits for the extraction to finish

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

PSCustomObject. The task (id and status link), or with -Wait its final status.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide)

