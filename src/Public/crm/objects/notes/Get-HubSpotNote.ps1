function Get-HubSpotNote {
    <#
    .SYNOPSIS
        Retrieves notes from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all notes.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType notes.
    .EXAMPLE
        Get-HubSpotNote -Limit 10 -Properties hs_note_body
        Returns 10 notes with the hs_note_body property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/notes/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'notes' @PSBoundParameters
    }
}