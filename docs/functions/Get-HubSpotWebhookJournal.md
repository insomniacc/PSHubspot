---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotWebhookJournal
schema: 2.0.0
---

# Get-HubSpotWebhookJournal

## SYNOPSIS
Retrieves entries of an app's webhooks journal

## SYNTAX

### Latest (Default)
```
Get-HubSpotWebhookJournal [-Count <Int32>] [-PortalId <String>] [-Hublet <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Earliest
```
Get-HubSpotWebhookJournal [-Earliest] [-Count <Int32>] [-PortalId <String>] [-Hublet <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### After
```
Get-HubSpotWebhookJournal -After <String> [-Count <Int32>] [-PortalId <String>] [-Hublet <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Offset
```
Get-HubSpotWebhookJournal -Offset <String[]> [-PortalId <String>] [-Hublet <String>]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the latest (by default) or earliest journal entry, the entries after an offset, or entries by offset.
-Count returns up to 100 entries at once.
Each entry has a url to download its events from (it expires) and the currentOffset to read on from.
The journal keeps the past 3 days.
Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.

## EXAMPLES

### EXAMPLE 1
```powershell
$Entry = Get-HubSpotWebhookJournal -Earliest
(Invoke-RestMethod $Entry.url).journalEvents
```

### EXAMPLE 2
```powershell
Get-HubSpotWebhookJournal -After $Offset -Count 100 | ForEach-Object { (Invoke-RestMethod $_.url).journalEvents }
Reads on from a stored offset
```

### EXAMPLE 3
```powershell
Get-HubSpotWebhookJournal -PortalId 123456 -Hublet eu1
```

## PARAMETERS

### -Earliest
Returns the earliest entries instead of the latest

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Earliest
Aliases:

Required: True
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -After
Returns the entries after this offset, e.g a stored currentOffset

```yaml
Type: System.String
Parameter Sets: After
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Offset
Returns the entries at these offsets

```yaml
Type: System.String[]
Parameter Sets: Offset
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Count
Returns this many entries

```yaml
Type: System.Int32
Parameter Sets: Latest, Earliest, After
Aliases:

Required: False
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -PortalId
Only the events of this HubSpot account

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

PSCustomObject. url, expiresAt and currentOffset.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide](https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide)

