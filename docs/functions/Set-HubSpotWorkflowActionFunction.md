---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotWorkflowActionFunction
schema: 2.0.0
---

# Set-HubSpotWorkflowActionFunction

## SYNOPSIS
Adds or replaces a custom workflow action's function

## SYNTAX

```
Set-HubSpotWorkflowActionFunction [-AppId] <String> [-DefinitionId] <String> -FunctionType <String>
 -Source <String> [-FunctionId <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Sets the JavaScript source of a custom workflow action's function, which HubSpot runs before the action's request or after fetching options or executing.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId 281786260 -FunctionType PRE_ACTION_EXECUTION -Source (Get-Content ./pre.js -Raw)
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
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FunctionType
The function's type

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Source
The function's JavaScript source

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FunctionId
The function's ID: for PRE_FETCH_OPTIONS and POST_FETCH_OPTIONS, the input field's name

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

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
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

PSCustomObject. The function's functionType (and id).
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/add-function](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/add-function)

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/update-function](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/update-function)

