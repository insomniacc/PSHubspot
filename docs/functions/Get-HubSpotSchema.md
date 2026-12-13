---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSchema
schema: 2.0.0
---

# Get-HubSpotSchema

## SYNOPSIS
Retrieves custom object schemas

## SYNTAX

```
Get-HubSpotSchema [[-ObjectType] <String[]>] [-IncludeProperties] [-IncludeAssociations]
 [-IncludeAuditMetadata] [-Archived] [[-AppId] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns every custom object schema in the account, or the given ones (read in one batch call).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSchema
```

### EXAMPLE 2
```powershell
Get-HubSpotSchema -ObjectType 2-123456 -IncludeProperties -IncludeAssociations
```

### EXAMPLE 3
```powershell
Get-HubSpotSchema -AppId 123456
Returns the media object schemas of a media bridge app (the -Include switches don't apply)
```

## PARAMETERS

### -ObjectType
Object type IDs (e.g 2-123456) or fully qualified names, by default all schemas are returned

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases: objectTypeId

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -IncludeProperties
Includes the property definitions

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

### -IncludeAssociations
Includes the association definitions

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

### -IncludeAuditMetadata
Includes who created and changed the schema, and when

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

### -Archived
Returns archived schemas (without -ObjectType)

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

### -AppId
A media bridge app's ID: returns the app's media object schemas instead (with the developer API key, see Set-HubSpotAuth)

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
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

PSCustomObject. The schemas, including objectTypeId (e.g 2-123456) and fullyQualifiedName.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide)

