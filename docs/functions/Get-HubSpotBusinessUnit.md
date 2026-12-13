---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotBusinessUnit
schema: 2.0.0
---

# Get-HubSpotBusinessUnit

## SYNOPSIS
Retrieves the business units (brands) of a user

## SYNTAX

```
Get-HubSpotBusinessUnit [-UserId] <String> [[-Name] <String[]>] [[-Properties] <String[]>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the business units a user belongs to.
Needs the Business Units (Brands) add-on.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotBusinessUnit -UserId 123 -Properties logoMetadata
```

## PARAMETERS

### -UserId
The user's ID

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

### -Name
Only returns business units with these names

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Business unit properties to return, e.g logoMetadata

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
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

PSCustomObject. Business units with id, name and the requested properties.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/brands/guide](https://developers.hubspot.com/docs/api-reference/latest/account/brands/guide)

