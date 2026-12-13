function New-HubSpotNote {
    <#
    .SYNOPSIS
        Creates a record in HubSpot notes
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType notes.
    .EXAMPLE
        New-HubSpotNote -Properties @{ hs_note_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/notes/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'notes' @PSBoundParameters
    }
}