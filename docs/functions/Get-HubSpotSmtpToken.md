---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotSmtpToken
schema: 2.0.0
---

# Get-HubSpotSmtpToken

## SYNOPSIS
Retrieves transactional email SMTP API tokens

## SYNTAX

### List (Default)
```
Get-HubSpotSmtpToken [-CampaignName <String>] [-EmailCampaignId <String>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Id
```
Get-HubSpotSmtpToken -TokenId <String> [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the SMTP API tokens for sending transactional email through HubSpot's SMTP server, by campaign, or one token.
Needs the transactional email add-on.
Passwords are only returned when a token is created or its password reset.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotSmtpToken -CampaignName 'Order confirmations'
```

## PARAMETERS

### -TokenId
The token's ID

```yaml
Type: System.String
Parameter Sets: Id
Aliases: id

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -CampaignName
Only returns tokens of this campaign name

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

### -EmailCampaignId
Only returns tokens of this email campaign ID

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

PSCustomObject. Tokens with id, campaignName, emailCampaignId and createContact.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide)

