function Set-HubSpotNote {
    <#
    .SYNOPSIS
        Updates a record in HubSpot notes
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType notes.
    .EXAMPLE
        Set-HubSpotNote -Id 123 -Properties @{ hs_note_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/notes/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'notes' @PSBoundParameters
    }
}