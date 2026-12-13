function Search-HubSpotQuote {
    <#
    .SYNOPSIS
        Searches quotes in HubSpot
    .DESCRIPTION
        Searches quotes with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType quotes.
    .EXAMPLE
        Search-HubSpotQuote -Filter @{ propertyName = 'hs_title'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 quotes that have a value for hs_title
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/quotes/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'quotes' @PSBoundParameters
    }
}