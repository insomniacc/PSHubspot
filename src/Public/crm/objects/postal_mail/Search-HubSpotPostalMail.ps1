function Search-HubSpotPostalMail {
    <#
    .SYNOPSIS
        Searches postal mail engagements in HubSpot
    .DESCRIPTION
        Searches postal mail engagements with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType postal_mail.
    .EXAMPLE
        Search-HubSpotPostalMail -Filter @{ propertyName = 'hs_postal_mail_body'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 postal mail engagements that have a value for hs_postal_mail_body
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'postal_mail' @PSBoundParameters
    }
}