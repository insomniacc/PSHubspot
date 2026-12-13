---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/New-HubSpotTimelineEvent
schema: 2.0.0
---

# New-HubSpotTimelineEvent

## SYNOPSIS
Adds an app's event to a record's timeline

## SYNTAX

### Single (Default)
```
New-HubSpotTimelineEvent -EventTypeName <String> [-Properties <Hashtable>] [-ObjectId <String>]
 [-ObjectType <String>] [-Email <String>] [-Utk <String>] [-Domain <String>] [-Id <String>]
 [-Timestamp <DateTime>] [-ExtraData <Object>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

### Batch
```
New-HubSpotTimelineEvent -InputObject <Hashtable[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Sends an event of one of an app's timeline event types, shown on a record's timeline.
The record is given by -ObjectId, or for contacts and companies by -Email, -Utk or -Domain.
Several events can be piped in with -InputObject, they are sent in one batch call.
Needs an OAuth app.
Event types are defined in a developer project's app-events component, which HubSpot only approves for technology partners' Marketplace apps.

## EXAMPLES

### EXAMPLE 1
```powershell
New-HubSpotTimelineEvent -EventTypeName 'webinar_registration' -Email 'jane@example.com' -Properties @{ webinarName = 'Q3 update' }
```

### EXAMPLE 2
```powershell
$Events = 1..3 | ForEach-Object { @{ eventTypeName = 'order_shipped'; id = "order-$_"; objectId = '123'; properties = @{ orderNumber = "$_" } } }
$Events | New-HubSpotTimelineEvent
```

## PARAMETERS

### -EventTypeName
The name of the app's event type

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
The event's property (token) values

```yaml
Type: System.Collections.Hashtable
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: @{}
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectId
The ID of the record the event is about

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectType
The fully qualified name of the record's object type, if not the event type's

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Email
The email address of the contact the event is about

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Utk
The usertoken (hubspotutk cookie) of the contact the event is about

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Domain
The domain of the company the event is about

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
A unique ID for the event, by default a new GUID

```yaml
Type: System.String
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: [guid]::NewGuid().ToString()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Timestamp
When the event happened, by default now

```yaml
Type: System.DateTime
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExtraData
Extra data shown in the event's details

```yaml
Type: System.Object
Parameter Sets: Single
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Whole events, each with eventTypeName, id, properties and the record (objectId, email, utk or domain)

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: Batch
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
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

PSCustomObject. The event, or the batch's results.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide](https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide)

