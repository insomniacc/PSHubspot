function Search-HubSpotDeal {
    <#
    .SYNOPSIS
        Searches deals in HubSpot
    .DESCRIPTION
        Searches deals with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType deals.
    .EXAMPLE
        Search-HubSpotDeal -Filter @{ propertyName = 'dealname'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 deals that have a value for dealname
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deals/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'deals' @PSBoundParameters
    }
}