function New-HubSpotEmail {
    <#
    .SYNOPSIS
        Creates a record in HubSpot email engagements
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType emails.
    .EXAMPLE
        New-HubSpotEmail -Properties @{ hs_email_subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/emails/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'emails' @PSBoundParameters
    }
}