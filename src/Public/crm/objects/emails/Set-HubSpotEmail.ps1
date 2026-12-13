function Set-HubSpotEmail {
    <#
    .SYNOPSIS
        Updates a record in HubSpot email engagements
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType emails.
    .EXAMPLE
        Set-HubSpotEmail -Id 123 -Properties @{ hs_email_subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/emails/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'emails' @PSBoundParameters
    }
}