function Search-HubSpotForecast {
    <#
    .SYNOPSIS
        Searches forecasts in HubSpot
    .DESCRIPTION
        Searches forecasts with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType forecasts.
    .EXAMPLE
        Search-HubSpotForecast -Filter @{ propertyName = 'hs_object_id'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 forecasts that have a value for hs_object_id
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'forecasts' @PSBoundParameters
    }
}