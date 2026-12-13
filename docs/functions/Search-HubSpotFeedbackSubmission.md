---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Search-HubSpotFeedbackSubmission
schema: 2.0.0
---

# Search-HubSpotFeedbackSubmission

## SYNOPSIS
Searches feedback submissions in HubSpot

## SYNTAX

```
Search-HubSpotFeedbackSubmission [-ProgressAction <ActionPreference>] [-Filter <Object[]>]
 [-FilterGroups <Object[]>] [-Query <String>] [-Sorts <Object[]>] [-Properties <String[]>] [-Limit <Int32>]
 [<CommonParameters>]
```

## DESCRIPTION
Searches feedback submissions with filters, a text query and sorting.

## EXAMPLES

### EXAMPLE 1
```powershell
Search-HubSpotFeedbackSubmission -Filter @{ propertyName = 'hs_content'; operator = 'HAS_PROPERTY' } -Limit 10
Returns 10 feedback submissions that have a value for hs_content
```

## PARAMETERS

### -Filter
Filters that must all match, e.g @{ propertyName = 'firstname'; operator = 'EQ'; value = 'Maria' }. Operators: EQ, NEQ, LT, LTE, GT, GTE, BETWEEN (value and highValue), IN, NOT_IN (values), HAS_PROPERTY, NOT_HAS_PROPERTY, CONTAINS_TOKEN, NOT_CONTAINS_TOKEN

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilterGroups
Groups of filters, a record matches if all filters in any group match, e.g @{ filters = @(...) }, @{ filters = @(...) }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Limit
The maximum number of records to return, 0 returns all

```yaml
Type: System.Int32
Parameter Sets: (All)
Aliases:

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

### -Properties
Properties to return, by default HubSpot returns a small set of default properties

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

### -Query
Text to search for in the object's default searchable properties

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

### -Sorts
Sort order, e.g @{ propertyName = 'createdate'; direction = 'DESCENDING' }

```yaml
Type: System.Object[]
Parameter Sets: (All)
Aliases:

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
Uses Search-HubSpotObject as a template function, with -ObjectType feedback_submissions.

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide)

