function Set-HubSpotMeeting {
    <#
    .SYNOPSIS
        Updates a record in HubSpot meeting engagements
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType meetings.
    .EXAMPLE
        Set-HubSpotMeeting -Id 123 -Properties @{ hs_meeting_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/meetings/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'meetings' @PSBoundParameters
    }
}