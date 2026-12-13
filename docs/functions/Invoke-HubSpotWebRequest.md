---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Invoke-HubSpotWebRequest
schema: 2.0.0
---

# Invoke-HubSpotWebRequest

## SYNOPSIS
Makes an authenticated call to the HubSpot API

## SYNTAX

```
Invoke-HubSpotWebRequest [-Uri] <String> [[-Method] <String>] [[-Headers] <Hashtable>] [[-Body] <Object>]
 [[-ContentType] <String>] [[-InFile] <String>] [[-OutFile] <String>] [-UseRestMethod] [-UseDeveloperApiKey]
 [[-MaxRetries] <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
A wrapper for Invoke-WebRequest / Invoke-RestMethod that adds the authentication set with Set-HubSpotAuth.
Relative URIs are resolved against https://api.hubapi.com.
Rate limited calls (429) are retried once the limit resets, except the daily limit.
Transient failures (503, and 502, 504 and connection failures for non POST calls) are retried with a backoff.
See -MaxRetries on Set-HubSpotAuth.
A failed call writes a non-terminating error including HubSpot's error message and returns nothing, use -ErrorAction Stop to throw instead.
Most commands use Invoke-HubSpotRestMethod, which also handles JSON and pagination.

## EXAMPLES

### EXAMPLE 1
```powershell
Invoke-HubSpotWebRequest -Uri "crm/objects/2026-09/contacts?limit=1"
Returns the raw response, including headers
```

### EXAMPLE 2
```powershell
Invoke-HubSpotWebRequest -Uri "crm/objects/2026-09/contacts" -Method Post -Body '{"properties":{"email":"a@b.com"}}' -ContentType "application/json" -UseRestMethod
```

## PARAMETERS

### -Uri
An absolute URI or one relative to https://api.hubapi.com, e.g crm/objects/2026-09/contacts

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

### -Method
The HTTP method

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: Get
Accept pipeline input: False
Accept wildcard characters: False
```

### -Headers
Additional request headers, authentication is added automatically

```yaml
Type: System.Collections.Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Body
The request body

```yaml
Type: System.Object
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ContentType
The content type of the request body

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InFile
Sends the content of this file as the request body

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OutFile
Saves the response body to this file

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

### -UseRestMethod
Returns the parsed response (Invoke-RestMethod) instead of the raw response (Invoke-WebRequest)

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

### -UseDeveloperApiKey
Authenticates with the developer API key (hapikey) instead of the access token, used by app management APIs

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

### -MaxRetries
Overrides the retry count set with Set-HubSpotAuth for this call

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: -1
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

## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/developer-tooling/platform/usage-guidelines](https://developers.hubspot.com/docs/developer-tooling/platform/usage-guidelines)

