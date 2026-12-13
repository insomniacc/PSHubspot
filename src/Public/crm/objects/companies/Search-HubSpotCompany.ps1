function Search-HubSpotCompany {
    <#
    .SYNOPSIS
        Searches companies in HubSpot
    .DESCRIPTION
        Searches companies with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType companies.
    .EXAMPLE
        Search-HubSpotCompany -Filter @{ propertyName = 'name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 companies that have a value for name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/companies/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'companies' @PSBoundParameters
    }
}