#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Marketing emails' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Maps list filters to the query' {
        Get-HubSpotMarketingEmail -Type BATCH_EMAIL -IsPublished $false -CreatedAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -IncludeStats | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Paginate -and $Query.type -eq 'BATCH_EMAIL' -and $Query.isPublished -eq 'false' -and $Query.createdAfter -eq '2026-01-01T00:00:00.0000000Z' -and $Query.includeStats -eq 'true' }
        Get-HubSpotMarketingEmail | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { -not $Query.ContainsKey('isPublished') }
    }

    It 'Reads an email, its draft or its variation' {
        Get-HubSpotMarketingEmail -EmailId 5 -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/emails/2026-09/5/draft' }
        Get-HubSpotMarketingEmail -EmailId 5 -Variation | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/emails/2026-09/5/ab-test/get-variation' }
    }

    It 'Updates the email or only its draft' {
        Set-HubSpotMarketingEmail -EmailId 5 -Subject s -Properties @{ name = 'n' } -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'marketing/emails/2026-09/5/draft' -and $Body.subject -eq 's' -and $Body.name -eq 'n' }
    }

    It 'Restores a revision live or into the draft' {
        Restore-HubSpotMarketingEmailRevision -EmailId 5 -RevisionId 7 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/emails/2026-09/5/revisions/7/restore' }
        Restore-HubSpotMarketingEmailRevision -EmailId 5 -RevisionId 7 -ToDraft -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/emails/2026-09/5/revisions/7/restore-to-draft' }
    }

    It 'Returns aggregate statistics, or per interval for piped emails' {
        $Start = [datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)
        Get-HubSpotMarketingEmailStatistic -Start $Start -End $Start.AddDays(1) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/statistics/list' -and $Query.startTimestamp -eq '2026-01-01T00:00:00.0000000Z' }
        ([PSCustomObject]@{ id = 1 }, [PSCustomObject]@{ id = 2 } | Get-HubSpotMarketingEmailStatistic -Start $Start -End $Start -Interval DAY)[0].id | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/statistics/histogram' -and $Query.emailIds.Count -eq 2 -and $Query.interval -eq 'DAY' }
    }

    It 'Sends single sends and transactional emails with the same body' {
        Send-HubSpotMarketingEmail -EmailId 5 -To a@example.com -CustomProperties @{ n = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/email-campaigns/2026-09/single-send' -and $Body.emailId -eq 5 -and $Body.message.to -eq 'a@example.com' -and $Body.message.cc.Count -eq 0 -and $Body.customProperties.n -eq 1 -and -not $Body.message.ContainsKey('from') }
        Send-HubSpotMarketingEmail -EmailId 5 -To a@example.com -Transactional | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/transactional/2026-09/single-email/send' }
    }

    It 'Creates SMTP tokens with createContact always set' {
        New-HubSpotSmtpToken -CampaignName c | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.campaignName -eq 'c' -and $Body.createContact -eq $false }
    }
}}

InModuleScope PSHubSpot { Describe 'Campaigns' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Reads one campaign directly, several in one batch, with dates as YYYY-MM-DD' {
        Get-HubSpotCampaign -CampaignId a -StartDate ([datetime]'2026-01-02') | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/a' -and $Query.startDate -eq '2026-01-02' }
        [PSCustomObject]@{ id = 'a' }, [PSCustomObject]@{ id = 'b' } | Get-HubSpotCampaign -Properties hs_name | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/read' -and $Body.inputs.Count -eq 2 -and $Query.properties -eq 'hs_name' }
        Get-HubSpotCampaign -Name x -Sort -createdAt | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Paginate -and $Query.name -eq 'x' -and $Query.sort -eq '-createdAt' }
    }

    It 'Creates a campaign from parameters, or piped ones in one batch' {
        New-HubSpotCampaign -Name n -StartDate ([datetime]'2026-03-01') -Properties @{ hs_notes = 'x' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09' -and $Body.properties.hs_name -eq 'n' -and $Body.properties.hs_start_date -eq '2026-03-01' -and $Body.properties.hs_notes -eq 'x' }
        @{ hs_name = 'a' }, @{ hs_name = 'b' } | New-HubSpotCampaign | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/create' -and $Body.inputs[1].properties.hs_name -eq 'b' }
    }

    It 'Updates one campaign with PATCH and piped updates in one batch' {
        Set-HubSpotCampaign a @{ hs_notes = 'x' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'marketing/campaigns/2026-09/a' -and $Body.properties.hs_notes -eq 'x' }
        @{ id = 'a'; properties = @{} }, @{ id = 'b'; properties = @{} } | Set-HubSpotCampaign | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/update' -and $Body.inputs.Count -eq 2 }
    }

    It 'Deletes piped campaigns in one batch' {
        [PSCustomObject]@{ id = 'a' }, [PSCustomObject]@{ id = 'b' } | Remove-HubSpotCampaign -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/archive' -and $Body.inputs[0].id -eq 'a' }
    }

    It 'Clones with every required flag set' {
        Copy-HubSpotCampaign -CampaignId a -Name c -PlanningBoard | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.sourceCampaignGuid -eq 'a' -and $Body.shouldCloneEdges -and $Body.shouldCloneTasks -eq $false -and $Body.assetsToClone -is [hashtable] }
    }

    It 'Addresses budget or spend items' {
        New-HubSpotCampaignBudgetItem -CampaignId a -Name n -Amount 5 -Order 1 -Spend | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'marketing/campaigns/2026-09/a/spend' -and $Body.amount -eq 5 }
        Get-HubSpotCampaignBudget -CampaignId a | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/a/budget/totals' }
    }

    It 'Needs a contact type for the contacts report' {
        { Get-HubSpotCampaignReport -CampaignId a -Type Contacts } | Should -Throw '*-ContactType*'
        Get-HubSpotCampaignReport -CampaignId a -Type Contacts -ContactType influencedContacts | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/a/reports/contacts/influencedContacts' -and $Paginate }
    }
}}

InModuleScope PSHubSpot { Describe 'Marketing events' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ objectId = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Reads events by ID, external IDs, or finds them by external event ID' {
        Get-HubSpotMarketingEvent -ExternalEventId x -ExternalAccountId a | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/events/x' -and $Query.externalAccountId -eq 'a' }
        Get-HubSpotMarketingEvent -ExternalEventId 'x y' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/x%20y/identifiers' }
        Get-HubSpotMarketingEvent -ExternalEventId x -AppOnly | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/events/search' -and $Query.q -eq 'x' }
    }

    It 'Creates, upserts, or batch upserts piped events, with custom properties as name/value pairs' {
        New-HubSpotMarketingEvent -ExternalAccountId a -ExternalEventId x -Name n -Organizer o -CustomProperties @{ p = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'marketing/marketing-events/2026-09/events' -and $Body.customProperties[0].name -eq 'p' -and $Body.customProperties[0].value -eq '1' -and -not $Body.ContainsKey('eventType') }
        New-HubSpotMarketingEvent -ExternalAccountId a -ExternalEventId x -Name n -Organizer o -Upsert | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'marketing/marketing-events/2026-09/events/x' -and $Body.customProperties.Count -eq 0 }
        @{ externalEventId = 'a' }, @{ externalEventId = 'b' } | New-HubSpotMarketingEvent | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/events/upsert' -and $Body.inputs.Count -eq 2 }
    }

    It 'Updates by ID or external IDs, always sending custom properties' {
        Set-HubSpotMarketingEvent -MarketingEventId 1 -Cancelled $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'marketing/marketing-events/2026-09/1' -and $Body.eventCancelled -eq $false -and $null -ne $Body.customProperties }
        Set-HubSpotMarketingEvent -ExternalEventId x -ExternalAccountId a -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/events/x' -and $Query.externalAccountId -eq 'a' -and $Body.eventName -eq 'n' -and -not $Body.ContainsKey('eventCancelled') }
    }

    It 'Deletes piped events in one batch, or by external ID with an app ID in one batch' {
        [PSCustomObject]@{ objectId = '1' }, [PSCustomObject]@{ objectId = '2' } | Remove-HubSpotMarketingEvent -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/archive' -and $Body.inputs[1].objectId -eq '2' }
        Remove-HubSpotMarketingEvent -ExternalEventId x, y -ExternalAccountId a -AppId 5 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/events/delete' -and $Body.inputs.Count -eq 2 -and $Body.inputs[0].appId -eq 5 }
    }

    It 'Records participants by ID or email on the matching endpoint' {
        [PSCustomObject]@{ id = '7' }, [PSCustomObject]@{ id = '8' } | Add-HubSpotMarketingEventParticipant -MarketingEventId 1 -State attend -Time ([datetime]::new(1970, 1, 1, 0, 0, 1, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/1/attendance/attend/create' -and $Body.inputs.Count -eq 2 -and $Body.inputs[0].vid -eq 7 -and $Body.inputs[0].interactionDateTime -eq 1000 }
        Add-HubSpotMarketingEventParticipant -ExternalEventId x -ExternalAccountId a -State register -Email a@example.com | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/attendance/x/register/email-create' -and $Query.externalAccountId -eq 'a' }
        Add-HubSpotMarketingEventParticipant -ExternalEventId x -ExternalAccountId a -State register -Email a@example.com -ExistingContactsOnly | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/events/x/register/email-upsert' }
        { Add-HubSpotMarketingEventParticipant -MarketingEventId 1 -State attend -ContactId 1 -Email a@example.com } | Should -Throw '*not both*'
        { Add-HubSpotMarketingEventParticipant -MarketingEventId 1 -State attend } | Should -Throw '*-ContactId or -Email*'
    }

    It 'Returns counts, a breakdown, or a contact''s participations' {
        Get-HubSpotMarketingEventParticipation -ExternalEventId x -ExternalAccountId a | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/participations/a/x' -and -not $Paginate }
        Get-HubSpotMarketingEventParticipation -MarketingEventId 1 -Breakdown -State ATTENDED | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/participations/1/breakdown' -and $Paginate -and $Query.state -eq 'ATTENDED' }
        Get-HubSpotMarketingEventParticipation -ContactId a@b.c | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/participations/contacts/a%40b.c/breakdown' }
    }

    It 'Associates lists by external IDs' {
        Add-HubSpotMarketingEventList -ExternalEventId x -ExternalAccountId a -ListId 9
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'marketing/marketing-events/2026-09/associations/a/x/lists/9' }
    }

    It 'Uses the developer API key for app settings' {
        Get-HubSpotMarketingEventSetting -AppId 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/5/settings' -and $UseDeveloperApiKey }
    }
}}

InModuleScope PSHubSpot { Describe 'Subscriptions' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @([PSCustomObject]@{ statuses = @([PSCustomObject]@{ status = 'SUBSCRIBED' }); wideStatuses = @([PSCustomObject]@{ status = 'UNSUBSCRIBED' }) }) } }
    }

    It 'Reads piped contacts in batches of 100 and returns their statuses' {
        $Statuses = 1..150 | ForEach-Object { "c$_@example.com" } | Get-HubSpotSubscriptionStatus
        $Statuses[0].status | Should -Be 'SUBSCRIBED'
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/statuses/batch/read' -and $Query.channel -eq 'EMAIL' -and $Body.inputs.Count -eq 50 -and $null -eq $Query.businessUnitId }
        (Get-HubSpotSubscriptionStatus a@example.com -UnsubscribedFromAll -BusinessUnitId 0)[0].status | Should -Be 'UNSUBSCRIBED'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/unsubscribe-all/read' -and $Query.businessUnitId -eq 0 }
    }

    It 'Sets a subscription status with its legal basis, or unsubscribes from all' {
        'a@example.com', 'b@example.com' | Set-HubSpotSubscriptionStatus -SubscriptionId 7 -Status NotSpecified -LegalBasis NON_GDPR -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/statuses/batch/write' -and $Body.inputs.Count -eq 2 -and $Body.inputs[1].subscriberIdString -eq 'b@example.com' -and $Body.inputs[0].statusState -eq 'NOT_SPECIFIED' -and $Body.inputs[0].legalBasis -eq 'NON_GDPR' -and -not $Body.inputs[0].ContainsKey('legalBasisExplanation') }
        Set-HubSpotSubscriptionStatus a@example.com -UnsubscribeFromAll -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/statuses/batch/unsubscribe-all' -and $Query.verbose -and $Body.inputs -eq 'a@example.com' }
    }

    It 'Lists campaign asset types, or the cloneable ones' {
        Get-HubSpotCampaignAssetType | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/asset-types' }
        Get-HubSpotCampaignAssetType -Cloneable | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/clone/asset-types' }
    }

    It 'Replaces and deletes campaign budget or spend items' {
        Set-HubSpotCampaignBudgetItem -CampaignId c -ItemId 1 -Name n -Amount 5 -Order 1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/c/budget/1' -and $Method -eq 'Put' -and $Body.amount -eq 5 -and -not $Body.ContainsKey('description') }
        Set-HubSpotCampaignBudgetItem -CampaignId c -ItemId 2 -Name n -Amount 5 -Order 1 -Description d -Spend | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/c/spend/2' -and $Body.description -eq 'd' }
        [PSCustomObject]@{ id = '3' } | Remove-HubSpotCampaignBudgetItem -CampaignId c -Spend -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/campaigns/2026-09/c/spend/3' -and $Method -eq 'Delete' }
    }

    It 'Removes a list from a marketing event by ID or external IDs' {
        Remove-HubSpotMarketingEventList -MarketingEventId 1 -ListId 9 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/associations/1/lists/9' }
        Remove-HubSpotMarketingEventList -ExternalEventId e -ExternalAccountId a -ListId 9 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'marketing/marketing-events/2026-09/associations/a/e/lists/9' }
    }
} }
