---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWebhookJournalStatus
schema: 2.0.0
---

# Get-HubSpotWebhookJournalStatus

## SYNOPSIS
Retrieves the status of a webhooks journal snapshot

## SYNTAX

```
Get-HubSpotWebhookJournalStatus [-StatusId] <String> [-Hublet <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns the status of a snapshot requested with New-HubSpotWebhookSnapshot.
HubSpot returns 404 until the status is available.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotWebhookSnapshot -PortalId 123456 -ObjectTypeId 0-1 -ObjectId 101 -Properties email | Get-HubSpotWebhookJournalStatus
```

## PARAMETERS

### -StatusId
The snapshot's status ID

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: snapshotStatusId

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Hublet
Uses the local journal of this data center, with only the events of accounts hosted there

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

PSCustomObject. id, status (PENDING, IN_PROGRESS, SUCCESS, FAILED or EXPIRED), errorCode, message, initiatedAt and completedAt.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide)

