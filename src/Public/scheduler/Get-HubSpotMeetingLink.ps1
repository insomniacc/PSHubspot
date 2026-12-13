function Get-HubSpotMeetingLink {
    <#
    .SYNOPSIS
        Retrieves meeting scheduler links
    .DESCRIPTION
        Returns the account's meeting links, or the booking information of one link by its slug: its settings, form fields and the busy times of its users.
    .OUTPUTS
        PSCustomObject. The meeting links (id, slug, link, name, type, organizerUserId, userIdsOfLinkMembers), or with -Slug: linkId, linkType, isOffline, customParams (durations and buffer time in milliseconds, availability, formFields, legalConsentOptions), allUsersBusyTimes and linkAvailability.
    .EXAMPLE
        Get-HubSpotMeetingLink -Type ROUND_ROBIN_CALENDAR
    .EXAMPLE
        Get-HubSpotMeetingLink -Slug jane-doe -TimeZone Europe/London
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-links
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/get-meeting-slug
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Slug', ValueFromPipelineByPropertyName)]
        [string]
        #The link's slug, the end of its URL
        $Slug,
        [Parameter(Mandatory, ParameterSetName = 'Slug')]
        [string]
        #The time zone of the busy times, e.g Europe/London
        $TimeZone,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Links with this name
        $Name,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Links of this organizer's user ID
        $OrganizerUserId,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('PERSONAL_LINK', 'GROUP_CALENDAR', 'ROUND_ROBIN_CALENDAR')]
        [string]
        #Links of this type
        $Type,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of links to return
        $Limit = 0
    )

    process {
        if($Slug){
            Invoke-HubSpotRestMethod -Uri "scheduler/2026-09/meetings/meeting-links/book/$([uri]::EscapeDataString($Slug))" -Query @{ timezone = $TimeZone }
        }else{
            Invoke-HubSpotRestMethod -Uri 'scheduler/2026-09/meetings/meeting-links' -Query @{ name = $Name; organizerUserId = $OrganizerUserId; type = $Type; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
