function New-HubSpotContact {
    <#
    .SYNOPSIS
        Creates a record in HubSpot contacts
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType contacts.
    .EXAMPLE
        New-HubSpotContact -Properties @{ email = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contacts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'contacts' @PSBoundParameters
    }
}