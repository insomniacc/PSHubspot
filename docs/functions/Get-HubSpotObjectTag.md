---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotObjectTag
schema: 2.0.0
---

# Get-HubSpotObjectTag

## SYNOPSIS
Retrieves record tags

## SYNTAX

```
Get-HubSpotObjectTag [-ObjectTypeId] <String> [[-TagId] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the tags of an object type (e.g deal tags), or one tag.
Tags label records that match their filters.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotObjectTag -ObjectTypeId 0-3
```

## PARAMETERS

### -ObjectTypeId
The object type ID, e.g 0-3 for deals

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

### -TagId
The tag's ID, by default all tags are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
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

PSCustomObject. Tags with id, name, color, description, filterBranch and filterPipelineIds.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide)

