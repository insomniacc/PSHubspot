---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSequence
schema: 2.0.0
---

# Get-HubSpotSequence

## SYNOPSIS
Retrieves sales sequences

## SYNTAX

### List (Default)
```
Get-HubSpotSequence [-Name <String>] [-UserId <String>] [-Limit <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotSequence [-SequenceId] <String> [-UserId <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Lists sequences, optionally filtered by name, or returns one sequence with its steps and settings.
Without -UserId the service account's sequences are returned (service keys); with -UserId, the sequences of that user (Sales or Service Hub Professional).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSequence -Name 'Follow up'
```

### EXAMPLE 2
```powershell
Get-HubSpotSequence -SequenceId 952896710 -UserId 51005861
```

## PARAMETERS

### -SequenceId
The sequence's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Name
Only returns sequences whose name contains this text

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserId
The HubSpot user whose sequences are returned, instead of the service account's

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
The maximum number of sequences to return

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

PSCustomObject. Sequences with id, name, userId, createdAt and updatedAt; one sequence also has steps and settings.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide)

[https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/list-sequences](https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/list-sequences)

