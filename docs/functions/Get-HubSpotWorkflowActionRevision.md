---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWorkflowActionRevision
schema: 2.0.0
---

# Get-HubSpotWorkflowActionRevision

## SYNOPSIS
Retrieves a custom workflow action's revisions

## SYNTAX

```
Get-HubSpotWorkflowActionRevision [-AppId] <String> [-DefinitionId] <String> [-RevisionId <String>]
 [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Lists the revisions of a custom workflow action definition (each change makes one), or returns one revision.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotWorkflowActionRevision -AppId 123456 -DefinitionId 281786260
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

### -RevisionId
The revision's ID, by default all revisions are returned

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

### -Limit
The maximum number of revisions to return

```yaml
Type: System.Int32
Parameter Sets: (All)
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

PSCustomObject. Revisions with id, revisionId, createdAt and the definition at that revision.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/revisions/get-revisions](https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/revisions/get-revisions)

