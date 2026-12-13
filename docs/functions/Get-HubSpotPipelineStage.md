---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPipelineStage
schema: 2.0.0
---

# Get-HubSpotPipelineStage

## SYNOPSIS
Retrieves the stages of a pipeline

## SYNTAX

```
Get-HubSpotPipelineStage [-ObjectType] <String> [-PipelineId] <String> [[-StageId] <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns every stage of a pipeline, or one stage.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPipelineStage -ObjectType deals -PipelineId default
```

### EXAMPLE 2
```powershell
Get-HubSpotPipelineStage -ObjectType tickets -PipelineId 0 -StageId 1
```

## PARAMETERS

### -ObjectType
The object type, e.g deals or tickets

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

### -PipelineId
The pipeline's ID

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

### -StageId
The stage's ID, by default all stages are returned

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: False
Position: 3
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

PSCustomObject. The stages, with id, label, displayOrder and metadata.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

