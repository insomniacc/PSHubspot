function New-HubSpotMeetingBooking {
    <#
    .SYNOPSIS
        Books a meeting through a meeting link
    .DESCRIPTION
        Books a meeting as a visitor would on the meeting link's page. Without a connected calendar the meeting is booked offline (isOffline, no calendar event).
        Find free times with Get-HubSpotMeetingLinkAvailability, and the link's form fields and consent checkboxes with Get-HubSpotMeetingLink -Slug.
    .OUTPUTS
        PSCustomObject. calendarEventId, contactId, start, end, duration, subject, isOffline and the booking's form fields.
    .EXAMPLE
        New-HubSpotMeetingBooking -Slug jane-doe -StartTime '2026-12-15 10:00' -Duration 30 -Email maria@example.com -FirstName Maria -LastName Garcia -TimeZone Europe/London
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/scheduler/meetings/create-meeting
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The link's slug, the end of its URL
        $Slug,
        [Parameter(Mandatory)]
        [datetime]
        #The meeting's start
        $StartTime,
        [Parameter(Mandatory)]
        [int]
        #The meeting's length in minutes, one of the link's durations
        $Duration,
        [Parameter(Mandatory)]
        [string]
        #The guest's email
        $Email,
        [Parameter(Mandatory)]
        [string]
        #The guest's first name
        $FirstName,
        [Parameter(Mandatory)]
        [string]
        #The guest's last name
        $LastName,
        [Parameter()]
        [string]
        #The guest's time zone, e.g Europe/London
        $TimeZone,
        [Parameter()]
        [string]
        #The guest's locale, e.g en-us
        $Locale,
        [Parameter()]
        [string[]]
        #Other guests' emails
        $GuestEmail,
        [Parameter()]
        [hashtable]
        #Answers to the link's form fields by field name
        $FormField = @{},
        [Parameter()]
        [hashtable]
        #Consent by communicationTypeId, e.g @{ '12345' = $true }
        $Consent = @{},
        [Parameter()]
        [string[]]
        #The IDs of the users likely to be free, for round robin links
        $LikelyAvailableUserId = @()
    )

    #? HubSpot takes startTime and duration in epoch ms and ms, as the guide shows (the schema says ISO 8601 and minutes)
    $Body = @{
        slug = $Slug; startTime = ([DateTimeOffset]$StartTime).ToUnixTimeMilliseconds(); duration = $Duration * 60000
        email = $Email; firstName = $FirstName; lastName = $LastName; likelyAvailableUserIds = @($LikelyAvailableUserId)
        formFields = @(foreach($Key in $FormField.Keys){ @{ name = $Key; value = [string]$FormField[$Key] } })
        legalConsentResponses = @(foreach($Key in $Consent.Keys){ @{ communicationTypeId = $Key; consented = [bool]$Consent[$Key] } })
    }
    if($TimeZone){ $Body.timezone = $TimeZone }
    if($Locale){ $Body.locale = $Locale }
    if($GuestEmail){ $Body.guestEmails = @($GuestEmail) }
    if($PSCmdlet.ShouldProcess("meeting link $Slug for $Email at $StartTime", 'Book')){
        Invoke-HubSpotRestMethod -Uri 'scheduler/2026-09/meetings/meeting-links/book' -Method Post -Body $Body
    }
}
