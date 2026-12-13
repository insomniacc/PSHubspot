function Search-HubSpotSubscription {
    <#
    .SYNOPSIS
        Searches commerce subscriptions in HubSpot
    .DESCRIPTION
        Searches commerce subscriptions with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType subscriptions.
    .EXAMPLE
        Search-HubSpotSubscription -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 commerce subscriptions that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-subscriptions/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'subscriptions' @PSBoundParameters
    }
}