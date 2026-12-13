function New-HubSpotMeeting {
    <#
    .SYNOPSIS
        Creates a record in HubSpot meeting engagements
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType meetings.
    .EXAMPLE
        New-HubSpotMeeting -Properties @{ hs_meeting_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/meetings/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'meetings' @PSBoundParameters
    }
}