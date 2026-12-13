#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Scheduler' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1' } }
    }

    It 'Reads a link''s booking info by its escaped slug' {
        Get-HubSpotMeetingLink -Slug 'team/sales' -TimeZone Europe/London | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'scheduler/2026-09/meetings/meeting-links/book/team%2Fsales' -and $Query.timezone -eq 'Europe/London' }
    }

    It 'Books in epoch milliseconds with form fields and consents' {
        New-HubSpotMeetingBooking -Slug s -StartTime ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -Duration 30 -Email a@b -FirstName F -LastName L -FormField @{ company = 'Acme' } -Consent @{ '9' = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.startTime -eq 1767225600000 -and $Body.duration -eq 1800000 -and $Body.formFields[0].name -eq 'company' -and $Body.legalConsentResponses[0].consented -and $Body.likelyAvailableUserIds.Count -eq 0 -and -not $Body.ContainsKey('timezone') }
    }

    It 'Creates a calendar meeting with the required properties' {
        New-HubSpotCalendarMeeting -OrganizerUserId 5 -OwnerId 6 -Title T -StartTime '2026-01-01 10:00' -EndTime '2026-01-01 10:30' -TimeZone UTC -Properties @{ hs_meeting_body = 'b' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.organizerUserId -eq '5' -and $Body.properties.hubspot_owner_id -eq '6' -and $Body.properties.hs_meeting_outcome -eq 'SCHEDULED' -and $Body.properties.hs_meeting_body -eq 'b' -and $Body.properties.hs_timestamp -eq $Body.properties.hs_meeting_start_time -and $Body.emailReminderSchedule.reminders.Count -eq 0 }
    }
} }
