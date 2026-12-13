---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotWorkflowAction
schema: 2.0.0
---

# New-HubSpotWorkflowAction

## SYNOPSIS
Creates a custom workflow action

## SYNTAX

```
New-HubSpotWorkflowAction [-AppId] <String> -ActionUrl <String> -ObjectTypes <String[]>
 -InputFields <Hashtable[]> -Labels <Hashtable> [-Properties <Hashtable>] [-Published]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Defines a custom workflow action for an app: HubSpot calls -ActionUrl when a workflow runs the action.
Actions are unpublished until -Published is given.
Functions are added with Set-HubSpotWorkflowActionFunction.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
$Labels = @{ en = @{ actionName = 'Send to ERP'; actionDescription = 'Sends the contact to the ERP'; inputFieldLabels = @{ account = 'Account' } } }
$Field = @{ isRequired = $true; typeDefinition = @{ name = 'account'; type = 'string'; fieldType = 'text' }; supportedValueTypes = @('STATIC_VALUE') }
New-HubSpotWorkflowAction -AppId 123456 -ActionUrl 'https://example.com/hubspot' -ObjectTypes CONTACT -InputFields $Field -Labels $Labels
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

### -ActionUrl
The URL HubSpot sends the action's requests to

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

### -ObjectTypes
The object types of workflows the action is available in, e.g CONTACT, DEAL

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputFields
The action's input fields, each with isRequired, typeDefinition and supportedValueTypes

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Labels
The action's labels by language, e.g @{ en = @{ actionName = '...'; inputFieldLabels = @{...} } }

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other fields of the definition, e.g outputFields, executionRules, objectRequestOptions

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Published
Publishes the action, so users can add it to workflows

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

PSCustomObject. The definition.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/create-action-definition](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/create-action-definition)

