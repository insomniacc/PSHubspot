function Search-HubSpotMeeting {
    <#
    .SYNOPSIS
        Searches meeting engagements in HubSpot
    .DESCRIPTION
        Searches meeting engagements with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType meetings.
    .EXAMPLE
        Search-HubSpotMeeting -Filter @{ propertyName = 'hs_meeting_title'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 meeting engagements that have a value for hs_meeting_title
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/meetings/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'meetings' @PSBoundParameters
    }
}