---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotMarketingEmail
schema: 2.0.0
---

# New-HubSpotMarketingEmail

## SYNOPSIS
Creates a marketing email

## SYNTAX

```
New-HubSpotMarketingEmail [-Name] <String> [[-Subject] <String>] [-Properties <Hashtable>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a draft marketing email.
-Properties takes any other field of the email, such as content, from, to, subscriptionDetails or campaign.
Use Copy-HubSpotMarketingEmail to start from an existing email, and Publish-HubSpotMarketingEmail to send it.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotMarketingEmail -Name 'March newsletter' -Subject 'News for March' -Properties @{ from = @{ fromName = 'Jane'; replyTo = 'jane@example.com' } }
```

### EXAMPLE 2
```powershell
New-HubSpotMarketingEmail -Name 'Order confirmation' -Subject 'Order {{ custom.orderNumber }}' -Properties @{ state = 'AUTOMATED_DRAFT'; subcategory = 'marketing_single_send_api' } | Publish-HubSpotMarketingEmail
Creates and publishes an email for single sends with Send-HubSpotMarketingEmail
```

## PARAMETERS

### -Name
The email's internal name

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

### -Subject
The email's subject line

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Other fields of the email

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @{}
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

PSCustomObject. The email.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/create-email](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/create-email)

