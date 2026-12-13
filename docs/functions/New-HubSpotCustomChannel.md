---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotCustomChannel
schema: 2.0.0
---

# New-HubSpotCustomChannel

## SYNOPSIS
Creates a custom conversation channel for an app

## SYNTAX

```
New-HubSpotCustomChannel -AppId <String> [-Name] <String> -Capabilities <Hashtable> [-WebhookUrl <String>]
 [-Description <String>] [-LogoUrl <String>] [-AccountConnectionRedirectUrl <String>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Creates a channel that connects a messaging service to HubSpot inboxes.
HubSpot sends the messages written in HubSpot to -WebhookUrl.
-Capabilities says what the channel supports: deliveryIdentifierTypes (HS_EMAIL_ADDRESS, HS_PHONE_NUMBER, CHANNEL_SPECIFIC_OPAQUE_ID) is required; also richText, allowInlineImages, allowOutgoingMessages, outgoingAttachmentTypes (FILE, QUICK_REPLIES), allowedFileAttachmentMimeTypes, maxFileAttachmentCount, maxFileAttachmentSizeBytes, maxTotalFileAttachmentSizeBytes and threadingModel (INTEGRATION_THREAD_ID or DELIVERY_IDENTIFIER).
Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotCustomChannel -AppId 123456 -Name 'SMS' -WebhookUrl 'https://example.com/hubspot' -Capabilities @{ deliveryIdentifierTypes = @('HS_PHONE_NUMBER'); threadingModel = 'DELIVERY_IDENTIFIER' }
```

## PARAMETERS

### -AppId
The app's ID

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

### -Name
The channel name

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

### -Capabilities
What the channel supports, see the description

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

### -WebhookUrl
The URL HubSpot sends outgoing messages and channel account events to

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

### -Description
The channel's description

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

### -LogoUrl
The URL of the channel's logo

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

### -AccountConnectionRedirectUrl
The URL HubSpot sends users to when they connect an account to an inbox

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

PSCustomObject. The new channel, including its id.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide)

