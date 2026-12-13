---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWorkflowAction
schema: 2.0.0
---

# Get-HubSpotWorkflowAction

## SYNOPSIS
Retrieves an app's custom workflow actions

## SYNTAX

### List (Default)
```
Get-HubSpotWorkflowAction [-AppId] <String> [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### RequiresObject
```
Get-HubSpotWorkflowAction [-AppId] <String> [-DefinitionId] <String> [-RequiresObject]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotWorkflowAction [-AppId] <String> [-DefinitionId] <String> [-Archived]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the custom workflow action definitions of an app, or returns one.
-RequiresObject returns whether the action needs an enrolled record.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotWorkflowAction -AppId 123456
```

## PARAMETERS

### -AppId
The app's ID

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

### -DefinitionId
The definition's ID

```yaml
Type: System.String
Parameter Sets: RequiresObject, Id
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -RequiresObject
Returns whether the action needs an enrolled record

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: RequiresObject
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Archived
Returns archived definitions

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: List, Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of definitions to return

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

PSCustomObject. Definitions with id, actionUrl, published, objectTypes, inputFields, outputFields, labels and functions.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/get-action-definitions](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/get-action-definitions)

