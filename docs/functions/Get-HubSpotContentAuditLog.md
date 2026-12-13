---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotContentAuditLog
schema: 2.0.0
---

# Get-HubSpotContentAuditLog

## SYNOPSIS
Retrieves the CMS content audit log

## SYNTAX

```
Get-HubSpotContentAuditLog [[-EventType] <String[]>] [[-ObjectType] <String[]>] [[-ObjectId] <String[]>]
 [[-UserId] <String[]>] [[-Before] <DateTime>] [[-Limit] <Int32>] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Returns who created, updated, unpublished or deleted CMS content (pages, blog posts, emails, templates...), newest first.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotContentAuditLog -EventType DELETED -Before (Get-Date).AddDays(-1) -Limit 50
```

## PARAMETERS

### -EventType
Only returns these events, e.g CREATED, UPDATED, UNPUBLISHED, DELETED

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectType
Only returns events on these object types, e.g BLOG_POST, LANDING_PAGE, EMAIL

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ObjectId
Only returns events on these objects

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UserId
Only returns events by these users

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Before
Only returns events before this time

```yaml
Type: System.DateTime
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of events to return

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: 0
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

PSCustomObject. Events with event, objectType, objectId, objectName, userId, fullName and timestamp.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/cms/content-audit/guide](https://developers.hubspot.com/docs/api-reference/latest/cms/content-audit/guide)

