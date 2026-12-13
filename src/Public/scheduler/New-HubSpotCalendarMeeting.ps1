function New-HubSpotCalendarMeeting {
    <#
    .SYNOPSIS
        Creates a meeting with an event in the organizer's calendar
    .DESCRIPTION
        Creates a meeting record and its event in the organizer's calendar. The organizer needs a connected calendar: without one HubSpot answers "There was a problem with the request."
    .OUTPUTS
        PSCustomObject. id, properties, createdAt and lastUpdatedAt of the meeting record.
    .EXAMPLE
        New-HubSpotCalendarMeeting -OrganizerUserId 51005861 -OwnerId 51005861 -Title 'Kick-off' -StartTime '2026-12-15 10:00' -EndTime '2026-12-15 10:30' -TimeZone Europe/London -Associations @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 200 }) }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/calendar/create-calendar-event
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The organizer's user ID
        $OrganizerUserId,
        [Parameter(Mandatory)]
        [string]
        #The meeting owner's ID (see Get-HubSpotOwner)
        $OwnerId,
        [Parameter(Mandatory)]
        [string]
        #The meeting's title
        $Title,
        [Parameter(Mandatory)]
        [datetime]
        #The meeting's start
        $StartTime,
        [Parameter(Mandatory)]
        [datetime]
        #The meeting's end
        $EndTime,
        [Parameter(Mandatory)]
        [string]
        #The meeting's time zone, e.g Europe/London
        $TimeZone,
        [Parameter()]
        [ValidateSet('SCHEDULED', 'COMPLETED', 'RESCHEDULED', 'NO_SHOW', 'CANCELED')]
        [string]
        #The meeting's outcome
        $Outcome = 'SCHEDULED',
        [Parameter()]
        [hashtable[]]
        #Records to associate with, e.g @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 200 }) } for a contact
        $Associations = @(),
        [Parameter()]
        [hashtable[]]
        #Email reminders, e.g @{ numberOfTimeUnits = 1; timeUnit = 'HOURS' } (MINUTES, HOURS, DAYS or WEEKS)
        $Reminder = @(),
        [Parameter()]
        [switch]
        #Includes the invite's description in the reminders
        $IncludeInviteDescription,
        [Parameter()]
        [hashtable]
        #Other meeting properties, e.g @{ hs_meeting_body = 'Agenda'; hs_meeting_location = 'Office' }
        $Properties = @{}
    )

    $Body = @{
        timezone = $TimeZone; associations = @($Associations)
        emailReminderSchedule = @{ reminders = @($Reminder); shouldIncludeInviteDescription = $IncludeInviteDescription.IsPresent }
        properties = @{
            hs_meeting_title = $Title; hs_meeting_outcome = $Outcome; hubspot_owner_id = $OwnerId
            hs_meeting_start_time = ([DateTimeOffset]$StartTime).ToString('o'); hs_meeting_end_time = ([DateTimeOffset]$EndTime).ToString('o'); hs_timestamp = ([DateTimeOffset]$StartTime).ToString('o')
        } + $Properties
    }
    if($PSCmdlet.ShouldProcess("calendar meeting $Title", 'Create')){
        Invoke-HubSpotRestMethod -Uri 'scheduler/2026-09/meetings/calendar' -Method Post -Query @{ organizerUserId = $OrganizerUserId } -Body $Body
    }
}
