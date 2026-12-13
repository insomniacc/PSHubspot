function Search-HubSpotNote {
    <#
    .SYNOPSIS
        Searches notes in HubSpot
    .DESCRIPTION
        Searches notes with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType notes.
    .EXAMPLE
        Search-HubSpotNote -Filter @{ propertyName = 'hs_note_body'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 notes that have a value for hs_note_body
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/notes/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'notes' @PSBoundParameters
    }
}