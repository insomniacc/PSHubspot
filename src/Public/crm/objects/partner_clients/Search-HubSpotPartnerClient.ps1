function Search-HubSpotPartnerClient {
    <#
    .SYNOPSIS
        Searches partner clients in HubSpot
    .DESCRIPTION
        Searches partner clients with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType partner_clients.
    .EXAMPLE
        Search-HubSpotPartnerClient -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 partner clients that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'partner_clients' @PSBoundParameters
    }
}