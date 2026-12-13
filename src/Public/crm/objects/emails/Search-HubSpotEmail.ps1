function Search-HubSpotEmail {
    <#
    .SYNOPSIS
        Searches email engagements in HubSpot
    .DESCRIPTION
        Searches email engagements with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType emails.
    .EXAMPLE
        Search-HubSpotEmail -Filter @{ propertyName = 'hs_email_subject'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 email engagements that have a value for hs_email_subject
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/emails/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'emails' @PSBoundParameters
    }
}