function Set-HubSpotListConversion {
    <#
    .SYNOPSIS
        Schedules converting an active list to a static list
    .DESCRIPTION
        Converts a DYNAMIC (active) list to a MANUAL (static) list on a date, or once its membership has not changed for a period.
    .OUTPUTS
        PSCustomObject. listId and requestedConversionTime.
    .EXAMPLE
        Set-HubSpotListConversion -ListId 12 -Date 2026-12-31
    .EXAMPLE
        Set-HubSpotListConversion -ListId 12 -Inactivity 3 -TimeUnit MONTH
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId,
        [Parameter(Mandatory, ParameterSetName = 'Date')]
        [datetime]
        #The day to convert the list on
        $Date,
        [Parameter(Mandatory, ParameterSetName = 'Inactivity')]
        [int]
        #Converts the list after this many -TimeUnit without membership changes
        $Inactivity,
        [Parameter(Mandatory, ParameterSetName = 'Inactivity')]
        [ValidateSet('DAY', 'WEEK', 'MONTH')]
        [string]
        #The unit of -Inactivity
        $TimeUnit
    )

    process {
        $Body = if($PSCmdlet.ParameterSetName -eq 'Date'){
            @{ conversionType = 'CONVERSION_DATE'; year = $Date.Year; month = $Date.Month; day = $Date.Day }
        }else{
            @{ conversionType = 'INACTIVITY'; offset = $Inactivity; timeUnit = $TimeUnit }
        }
        if($PSCmdlet.ShouldProcess("list $ListId", 'Schedule conversion to a static list')){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/schedule-conversion" -Method Put -Body $Body
        }
    }
}
