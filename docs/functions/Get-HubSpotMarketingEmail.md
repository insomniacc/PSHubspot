---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotMarketingEmail
schema: 2.0.0
---

# Get-HubSpotMarketingEmail

## SYNOPSIS
Retrieves marketing emails

## SYNTAX

### List (Default)
```
Get-HubSpotMarketingEmail [-Type <String>] [-Campaign <String>] [-IsPublished <Boolean>]
 [-CreatedAfter <DateTime>] [-UpdatedAfter <DateTime>] [-Sort <String[]>] [-Properties <String[]>]
 [-IncludeStats] [-Archived] [-Limit <Int32>] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

### Id
```
Get-HubSpotMarketingEmail -EmailId <String> [-Draft] [-Variation] [-Properties <String[]>] [-IncludeStats]
 [-Archived] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns marketing emails, filtered by type, campaign, publish state or dates, or one email.
With -EmailId, -Draft returns the email's draft (unpublished changes) and -Variation its A/B test variation.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotMarketingEmail -Type BATCH_EMAIL -IsPublished $true -IncludeStats
```

### EXAMPLE 2
```powershell
Get-HubSpotMarketingEmail -EmailId 123 -Draft
```

## PARAMETERS

### -EmailId
The email's ID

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

### -Draft
Returns the email's draft

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Variation
Returns the email's A/B test variation

```yaml
Type: System.Management.Automation.SwitchParameter
Parameter Sets: Id
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
Only returns emails of this type, e.g BATCH_EMAIL or AUTOMATED_EMAIL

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

### -Campaign
Only returns emails of this campaign (its GUID)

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

### -IsPublished
Only returns published ($true) or unpublished ($false) emails

```yaml
Type: System.Nullable`1[System.Boolean]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -CreatedAfter
Only returns emails created after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -UpdatedAfter
Only returns emails updated after this time

```yaml
Type: System.DateTime
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sort
Sorts by these properties, prefix with - for descending, e.g -updatedAt

```yaml
Type: System.String[]
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Properties
Only returns these properties of each email

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -IncludeStats
Includes the emails' send statistics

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

### -Archived
Returns archived emails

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
The maximum number of emails to return

```yaml
Type: System.Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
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

PSCustomObject. Marketing emails.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/guide](https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/guide)

