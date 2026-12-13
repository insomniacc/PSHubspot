---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotSmtpToken
schema: 2.0.0
---

# New-HubSpotSmtpToken

## SYNOPSIS
Creates a transactional email SMTP API token

## SYNTAX

```
New-HubSpotSmtpToken [-CampaignName] <String> [-CreateContact] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a token (user name and password) for sending transactional email through HubSpot's SMTP server.
Needs the transactional email add-on.
The password is only returned now: store it safely.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotSmtpToken -CampaignName 'Order confirmations' -CreateContact
```

## PARAMETERS

### -CampaignName
The name of the email campaign the token's emails are grouped under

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

### -CreateContact
Creates contacts for recipients that are not contacts yet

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

PSCustomObject. The token, with its password.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide)

