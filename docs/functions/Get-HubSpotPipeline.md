---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPipeline
schema: 2.0.0
---

# Get-HubSpotPipeline

## SYNOPSIS
Retrieves pipelines and their stages

## SYNTAX

```
Get-HubSpotPipeline [-ObjectType] <String> [[-PipelineId] <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns every pipeline of an object type (deals, tickets, appointments, courses, listings, leads, orders, services or custom objects), or one pipeline.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPipeline -ObjectType deals
```

### EXAMPLE 2
```powershell
(Get-HubSpotPipeline -ObjectType deals -PipelineId default).stages | Select-Object id, label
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
The pipeline's ID, by default all pipelines are returned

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

PSCustomObject. The pipelines, each with its stages.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/guide)

