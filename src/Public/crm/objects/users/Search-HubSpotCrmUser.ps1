function Search-HubSpotCrmUser {
    <#
    .SYNOPSIS
        Searches CRM user records in HubSpot
    .DESCRIPTION
        Searches CRM user records with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType users.
    .EXAMPLE
        Search-HubSpotCrmUser -Filter @{ propertyName = 'hs_internal_user_id'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 CRM user records that have a value for hs_internal_user_id
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/users/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'users' @PSBoundParameters
    }
}