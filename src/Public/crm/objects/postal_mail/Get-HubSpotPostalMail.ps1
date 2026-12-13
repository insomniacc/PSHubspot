function Get-HubSpotPostalMail {
    <#
    .SYNOPSIS
        Retrieves postal mail engagements from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all postal mail engagements.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType postal_mail.
    .EXAMPLE
        Get-HubSpotPostalMail -Limit 10 -Properties hs_postal_mail_body
        Returns 10 postal mail engagements with the hs_postal_mail_body property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'postal_mail' @PSBoundParameters
    }
}