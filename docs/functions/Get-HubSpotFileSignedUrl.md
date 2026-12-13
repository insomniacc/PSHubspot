---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotFileSignedUrl
schema: 2.0.0
---

# Get-HubSpotFileSignedUrl

## SYNOPSIS
Creates a temporary URL to a private file

## SYNTAX

```
Get-HubSpotFileSignedUrl [-Id] <String> [-ExpirationSeconds <Int32>] [-Size <String>] [-Upscale]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns a signed URL that gives access to a file, or a resized copy of an image, until it expires.

## EXAMPLES

### EXAMPLE 1
```powershell
(Get-HubSpotFileSignedUrl -Id 537536055520 -ExpirationSeconds 600).url
```

### EXAMPLE 2
```powershell
Get-HubSpotFileSignedUrl -Id 537536055520 -Size thumb
```

## PARAMETERS

### -Id
The file ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -ExpirationSeconds
How long the URL works for, in seconds

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -Size
Returns a URL to a resized copy of an image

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

### -Upscale
Enlarges an image smaller than -Size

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

PSCustomObject. url, expiresAt, name, extension, type, size, height and width.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/files/guide](https://developers.hubspot.com/docs/api-reference/latest/files/guide)

