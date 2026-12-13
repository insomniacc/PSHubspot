---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Start-HubSpotExport
schema: 2.0.0
---

# Start-HubSpotExport

## SYNOPSIS
Exports records to a file

## SYNTAX

### View (Default)
```
Start-HubSpotExport -ObjectType <String> -Properties <String[]> [-Name <String>] [-Format <String>]
 [-Language <String>] [-AssociatedObjectType <String[]>] [-Filter <Hashtable[]>]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### List
```
Start-HubSpotExport -ObjectType <String> -Properties <String[]> [-Name <String>] [-Format <String>]
 [-Language <String>] [-AssociatedObjectType <String[]>] -ListId <String> [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Starts exporting the records of an object type, optionally filtered, or the members of a list.
The export runs in the background:
Get-HubSpotExport -Status returns the file's download URL once it is COMPLETE.
HubSpot runs one export at a time, and can't export a list in the first seconds after it is created.

## EXAMPLES

### EXAMPLE 1
```powershell
$Export = Start-HubSpotExport -ObjectType contacts -Properties email, firstname
do { Start-Sleep -Seconds 5; $Status = Get-HubSpotExport -ExportId $Export.id -Status } until($Status.status -eq 'COMPLETE')
Invoke-WebRequest -Uri $Status.result -OutFile contacts.zip
```

### EXAMPLE 2
```powershell
Start-HubSpotExport -ObjectType contacts -Properties email -Filter @{ propertyName = 'lifecyclestage'; operator = 'EQ'; value = 'customer' } -Format XLSX
```

### EXAMPLE 3
```powershell
Start-HubSpotExport -ObjectType contacts -Properties email -ListId 12
```

## PARAMETERS

### -ObjectType
The object type, e.g contacts or 0-1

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

### -Properties
The properties to export

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The export's name

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: "PSHubSpot export $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
Accept pipeline input: False
Accept wildcard characters: False
```

### -Format
The file format

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: CSV
Accept pipeline input: False
Accept wildcard characters: False
```

### -Language
The language of headers and values, e.g EN, DE or FR

```yaml
Type: System.String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: EN
Accept pipeline input: False
Accept wildcard characters: False
```

### -AssociatedObjectType
Associated object types to include, e.g companies

```yaml
Type: System.String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### -Filter
Filters (propertyName, operator, value) that records must all match, as for Search-HubSpotObject

```yaml
Type: System.Collections.Hashtable[]
Parameter Sets: View
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ListId
Exports the members of this list instead

```yaml
Type: System.String
Parameter Sets: List
Aliases:

Required: True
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

PSCustomObject. The export's id.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/crm/exports/guide](https://developers.hubspot.com/docs/api-reference/latest/crm/exports/guide)

