function Search-HubSpotPartnerService {
    <#
    .SYNOPSIS
        Searches partner services in HubSpot
    .DESCRIPTION
        Searches partner services with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType partner_services.
    .EXAMPLE
        Search-HubSpotPartnerService -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 partner services that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'partner_services' @PSBoundParameters
    }
}