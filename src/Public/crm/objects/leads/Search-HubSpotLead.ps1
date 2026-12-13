function Search-HubSpotLead {
    <#
    .SYNOPSIS
        Searches leads in HubSpot
    .DESCRIPTION
        Searches leads with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType leads.
    .EXAMPLE
        Search-HubSpotLead -Filter @{ propertyName = 'hs_lead_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 leads that have a value for hs_lead_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/leads/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'leads' @PSBoundParameters
    }
}