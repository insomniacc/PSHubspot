function Get-HubSpotEmail {
    <#
    .SYNOPSIS
        Retrieves email engagements from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all email engagements.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType emails.
    .EXAMPLE
        Get-HubSpotEmail -Limit 10 -Properties hs_email_subject
        Returns 10 email engagements with the hs_email_subject property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/emails/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'emails' @PSBoundParameters
    }
}