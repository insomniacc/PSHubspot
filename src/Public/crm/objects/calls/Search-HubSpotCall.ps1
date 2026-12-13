function Search-HubSpotCall {
    <#
    .SYNOPSIS
        Searches calls in HubSpot
    .DESCRIPTION
        Searches calls with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType calls.
    .EXAMPLE
        Search-HubSpotCall -Filter @{ propertyName = 'hs_call_title'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 calls that have a value for hs_call_title
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/calls/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'calls' @PSBoundParameters
    }
}