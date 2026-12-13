function Search-HubSpotContact {
    <#
    .SYNOPSIS
        Searches contacts in HubSpot
    .DESCRIPTION
        Searches contacts with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType contacts.
    .EXAMPLE
        Search-HubSpotContact -Filter @{ propertyName = 'email'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 contacts that have a value for email
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contacts/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'contacts' @PSBoundParameters
    }
}