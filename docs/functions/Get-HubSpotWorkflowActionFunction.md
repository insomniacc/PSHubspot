---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWorkflowActionFunction
schema: 2.0.0
---

# Get-HubSpotWorkflowActionFunction

## SYNOPSIS
Retrieves a custom workflow action's functions

## SYNTAX

```
Get-HubSpotWorkflowActionFunction [-AppId] <String> [-DefinitionId] <String> [-FunctionType <String>]
 [-FunctionId <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the function types of a custom workflow action, or with -FunctionType returns that function's source.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId 281786260 -FunctionType PRE_ACTION_EXECUTION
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
Aliases: id

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -FunctionType
The function's type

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

PSCustomObject. Functions with functionType, and with -FunctionType, functionSource.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/get-functions](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/get-functions)

