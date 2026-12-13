function New-HubSpotPostalMail {
    <#
    .SYNOPSIS
        Creates a record in HubSpot postal mail engagements
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType postal_mail.
    .EXAMPLE
        New-HubSpotPostalMail -Properties @{ hs_postal_mail_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'postal_mail' @PSBoundParameters
    }
}