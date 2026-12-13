function Set-HubSpotContact {
    <#
    .SYNOPSIS
        Updates a record in HubSpot contacts
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType contacts.
    .EXAMPLE
        Set-HubSpotContact -Id 123 -Properties @{ email = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contacts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'contacts' @PSBoundParameters
    }
}