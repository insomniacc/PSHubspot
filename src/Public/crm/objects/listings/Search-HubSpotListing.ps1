function Search-HubSpotListing {
    <#
    .SYNOPSIS
        Searches listings in HubSpot
    .DESCRIPTION
        Searches listings with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType listings.
    .EXAMPLE
        Search-HubSpotListing -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 listings that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/listings/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'listings' @PSBoundParameters
    }
}