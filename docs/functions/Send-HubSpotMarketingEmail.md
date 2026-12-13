---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Send-HubSpotMarketingEmail
schema: 2.0.0
---

# Send-HubSpotMarketingEmail

## SYNOPSIS
Sends a marketing or transactional email to one recipient

## SYNTAX

```
Send-HubSpotMarketingEmail [-EmailId] <Int64> [-To] <String> [[-From] <String>] [[-ReplyTo] <String[]>]
 [[-Cc] <String[]>] [[-Bcc] <String[]>] [[-SendId] <String>] [[-ContactProperties] <Hashtable>]
 [[-CustomProperties] <Hashtable>] [-Transactional] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Sends a published email made for single sends to one recipient, filling in its personalization tokens.
Make one in HubSpot's email tool (an automated email with the send method "Through an API"), or with New-HubSpotMarketingEmail -Properties @{ state = 'AUTOMATED_DRAFT'; subcategory = 'marketing_single_send_api' } and Publish-HubSpotMarketingEmail.
-Transactional sends a transactional email, which needs the transactional email add-on.
Single sends of marketing emails need Marketing Hub Enterprise.
The send is asynchronous: the result has a statusId and status.

## EXAMPLES

### EXAMPLE 1
```powershell
Send-HubSpotMarketingEmail -EmailId 123 -To 'jane@example.com' -ContactProperties @{ firstname = 'Jane' } -CustomProperties @{ orderNumber = '1001' }
```

## PARAMETERS

### -EmailId
The ID of the email to send

```yaml
Type: System.Int64
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -To
The recipient's email address

```yaml
Type: System.String
Parameter Sets: (All)
Aliases: email

Required: True
Position: 2
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -From
The sender, e.g 'Jane \<jane@example.com\>', by default the email's

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ReplyTo
Reply-to addresses

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Cc
Cc addresses

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Bcc
Bcc addresses

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -SendId
An ID for the send, so the same send is not repeated

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContactProperties
Contact property values for the recipient's personalization tokens, also saved to the contact

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -CustomProperties
Values for the email's custom tokens, e.g {{ custom.orderNumber }}

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -Transactional
Sends a transactional email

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

PSCustomObject. The send's status.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/single-send/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/single-send/guide)

[https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide)

