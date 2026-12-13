---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Test-HubSpotSourceCode
schema: 2.0.0
---

# Test-HubSpotSourceCode

## SYNOPSIS
Validates a file for the CMS developer file system

## SYNTAX

```
Test-HubSpotSourceCode [-Path] <String> [-File] <String> [-Environment <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Checks a local file (e.g a HubL template) as if it were uploaded to the path, without uploading it.
Returns $true when it is valid; otherwise $false, with HubSpot's message as a warning.

## EXAMPLES

### EXAMPLE 1
```powershell
Test-HubSpotSourceCode -Path 'my-theme/templates/home.html' -File ./home.html
```

## PARAMETERS

### -Path
The file's path in the developer file system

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

### -File
The local file to validate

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

### -Environment
The file system's environment

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: Published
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

System.Boolean.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide)

