function Search-HubSpotService {
    <#
    .SYNOPSIS
        Searches services in HubSpot
    .DESCRIPTION
        Searches services with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType services.
    .EXAMPLE
        Search-HubSpotService -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 services that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/services/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'services' @PSBoundParameters
    }
}