function Get-HubSpotForecast {
    <#
    .SYNOPSIS
        Retrieves forecasts from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all forecasts.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType forecasts.
    .EXAMPLE
        Get-HubSpotForecast -Limit 10 -Properties hs_object_id
        Returns 10 forecasts with the hs_object_id property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/forecasts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'forecasts' @PSBoundParameters
    }
}