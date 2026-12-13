---
external help file: PSHubSpot-help.xml
Module Name: PSHubSpot
online version: https://github.com/insomniacc/PSHubSpot/wiki/Get-HubSpotIpRange
schema: 2.0.0
---

# Get-HubSpotIpRange

## SYNOPSIS
Retrieves HubSpot's IP ranges

## SYNTAX

```
Get-HubSpotIpRange [[-Direction] <String[]>] [[-Service] <String[]>] [-Simple]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the IP ranges HubSpot's services use, e.g to let HubSpot's calls to your servers through a firewall.

## EXAMPLES

### EXAMPLE 1
```powershell
Get-HubSpotIpRange -Service API
```

### EXAMPLE 2
```powershell
Get-HubSpotIpRange -Direction EGRESS -Simple
```

## PARAMETERS

### -Direction
Ranges of these directions, EGRESS for traffic from HubSpot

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

### -Service
Ranges of these services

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

### -Simple
Returns the CIDR strings only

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

PSCustomObject. cidr, direction, service and description. With -Simple, the CIDR strings only.
## NOTES

## RELATED LINKS

[https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide](https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide)

