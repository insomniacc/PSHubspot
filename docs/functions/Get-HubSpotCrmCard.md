---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotCrmCard
schema: 2.0.0
---

# Get-HubSpotCrmCard

## SYNOPSIS
Retrieves an app's classic CRM cards

## SYNTAX

### App (Default)
```
Get-HubSpotCrmCard -AppId <String> [-CardId <String>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Sample
```
Get-HubSpotCrmCard [-SampleResponse] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the CRM cards of an app, or one card.
-SampleResponse returns an example of the data a card's target URL should return.
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotCrmCard -AppId 123456
```

### EXAMPLE 2
```powershell
Get-HubSpotCrmCard -SampleResponse
```

## PARAMETERS

### -AppId
The app's ID

```yaml
Type: System.String
Parameter Sets: App
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CardId
The card's ID, by default all cards are returned

```yaml
Type: System.String
Parameter Sets: App
Aliases: id

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SampleResponse
Returns a sample of the response a card's target URL should send

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Sample
Aliases:

Required: True
Position: Named
Default value: False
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

PSCustomObject. The cards.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide)

