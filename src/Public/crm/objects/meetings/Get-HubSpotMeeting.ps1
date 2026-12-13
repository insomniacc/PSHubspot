function Get-HubSpotMeeting {
    <#
    .SYNOPSIS
        Retrieves meeting engagements from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all meeting engagements.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType meetings.
    .EXAMPLE
        Get-HubSpotMeeting -Limit 10 -Properties hs_meeting_title
        Returns 10 meeting engagements with the hs_meeting_title property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/meetings/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'meetings' @PSBoundParameters
    }
}