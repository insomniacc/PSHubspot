---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotPipelineApproval
schema: 2.0.0
---

# Get-HubSpotPipelineApproval

## SYNOPSIS
Retrieves the approval status of a record

## SYNTAX

```
Get-HubSpotPipelineApproval [-ObjectTypeId] <String> [-PipelineId] <String> [-ObjectId] <String>
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the status of a record's approval in a pipeline with an approvalStage rule.
Pipeline governance needs an OAuth app (private apps are refused) and a Sales or Service Hub Enterprise account.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotPipelineApproval -ObjectTypeId 0-3 -PipelineId default -ObjectId 123456
```

## PARAMETERS

### -ObjectTypeId
The object type ID, e.g 0-3 for deals or 0-5 for tickets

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

### -ObjectId
The record's ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: id

Required: True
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

PSCustomObject. The approval's status.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/pipelines/rules/guide)

