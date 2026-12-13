---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Set-HubSpotCustomChannelStagingToken
schema: 2.0.0
---

# Set-HubSpotCustomChannelStagingToken

## SYNOPSIS
Completes the account details while a user connects a custom channel account

## SYNTAX

```
Set-HubSpotCustomChannelStagingToken [-ChannelId] <String> [-AccountToken] <String> [-AccountName <String>]
 [-DeliveryIdentifier <Hashtable>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
When a user connects an account of a custom channel to an inbox, HubSpot sends them to the channel's account connection URL with an accountToken.
This sets the account's name and delivery identifier for that token, before the user is sent back to HubSpot's redirectUrl.
Uses the access token of the app that owns the channel, installed in the account.

## EXAMPLES

### EXAMPLE 1
```powershell
Set-HubSpotCustomChannelStagingToken -ChannelId 4137455 -AccountToken $Token -AccountName 'Support SMS' -DeliveryIdentifier @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' }
```

## PARAMETERS

### -ChannelId
The custom channel's ID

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

### -AccountToken
The accountToken HubSpot sent to the account connection URL

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AccountName
The account's name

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

### -DeliveryIdentifier
The account's delivery identifier, e.g @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' }

```yaml
Type: System.Collections.Hashtable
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

PSCustomObject. The staging token.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide](https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide)

