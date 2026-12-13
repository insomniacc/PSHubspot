function Get-HubSpotForecastType {
    <#
    .SYNOPSIS
        Retrieves forecast types
    .DESCRIPTION
        Returns the forecast types set up in the account's forecast settings, or one of them.
    .OUTPUTS
        PSCustomObject. The forecast type settings.
    .EXAMPLE
        Get-HubSpotForecastType
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The forecast type's ID, by default all forecast types are returned
        $ForecastTypeId
    )

    process {
        if($ForecastTypeId){
            Invoke-HubSpotRestMethod -Uri "forecast-settings/2026-09/forecast-types/$ForecastTypeId"
        }else{
            (Invoke-HubSpotRestMethod -Uri 'forecast-settings/2026-09/forecast-types').results
        }
    }
}
