---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Invoke-HubSpotRestMethod
schema: 2.0.0
---

# Invoke-HubSpotRestMethod

## SYNOPSIS
Calls a HubSpot JSON API, with query string building and pagination

## SYNTAX

```
Invoke-HubSpotRestMethod [-Uri] <String> [[-Method] <String>] [[-Query] <IDictionary>] [[-Body] <Object>]
 [[-ContentType] <String>] [[-Form] <IDictionary>] [-Paginate] [[-Limit] <Int32>] [-UseDeveloperApiKey]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Builds the query string from -Query, sends -Body as JSON and returns the parsed response.
With -Paginate the items in the response's 'results' are returned, following 'paging.next.after' until there are no more pages (or -Limit items were returned).
GET calls pass 'after' in the query string, other methods in the body (e.g search), so they need -Body as a hashtable.
Batch APIs return failed inputs in the 'errors' of a successful (207) response, each is written as a non-terminating error.
Uses Invoke-HubSpotWebRequest, so authentication, rate limiting and retries are handled the same way.

## EXAMPLES

### EXAMPLE 1
```powershell
Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/contacts" -Query @{ limit = 100; properties = 'email','firstname' } -Paginate
Returns every contact with the email and firstname properties
```

### EXAMPLE 2
```powershell
Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/contacts/search" -Method Post -Body @{ query = 'maria'; limit = 10 } -Paginate -Limit 25
Returns the first 25 contacts matching a search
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

### -Query
Query string parameters.
Arrays are sent as repeated parameters, empty values are skipped.

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Body
The request body, sent as JSON (strings are sent as they are)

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
The body's content type, JSON by default

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: Application/json; charset=utf-8
Accept pipeline input: False
Accept wildcard characters: False
```

### -Form
A multipart/form-data body instead of -Body: FileInfo values (e.g from Get-Item) are sent as files, other values as text (non-strings as JSON)

```yaml
Type: System.Collections.IDictionary
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Paginate
Returns the items from each page of results instead of the response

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

### -Limit
With -Paginate, the maximum number of items to return.
0 returns all.

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -UseDeveloperApiKey
Authenticates with the developer API key (hapikey) instead of the access token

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

[https://developers.hubspot.com/docs/api-reference/latest/overview](https://developers.hubspot.com/docs/api-reference/latest/overview)

