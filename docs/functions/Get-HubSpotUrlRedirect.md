---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotUrlRedirect
schema: 2.0.0
---

# Get-HubSpotUrlRedirect

## SYNOPSIS
Retrieves URL redirects

## SYNTAX

### List (Default)
```
Get-HubSpotUrlRedirect [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotUrlRedirect [-RedirectId] <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the account's URL redirects, or returns one by ID.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotUrlRedirect | Where-Object routePrefix -like '/old/*'
```

## PARAMETERS

### -RedirectId
The redirect's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Archived
Returns archived redirects

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of redirects to return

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

PSCustomObject. Redirects with id, routePrefix, destination, redirectStyle, precedence and their matching options.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/guide)

