function Set-HubSpotPostalMail {
    <#
    .SYNOPSIS
        Updates a record in HubSpot postal mail engagements
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType postal_mail.
    .EXAMPLE
        Set-HubSpotPostalMail -Id 123 -Properties @{ hs_postal_mail_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'postal_mail' @PSBoundParameters
    }
}