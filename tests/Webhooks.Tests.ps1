#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Webhooks' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @([PSCustomObject]@{ url = 'u' }); url = 'u'; snapshotResponses = @('s') } }
    }

    It 'Subscribes an app with the developer API key, active by default' {
        New-HubSpotWebhookSubscription -AppId 7 -EventType contact.propertyChange -PropertyName email | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $UseDeveloperApiKey -and $Uri -eq 'app-webhooks/2026-09/7/subscriptions' -and $Body.active -and $Body.propertyName -eq 'email' -and -not $Body.ContainsKey('objectTypeId') }
    }

    It 'Pauses one subscription directly, or piped ones in a batch' {
        Set-HubSpotWebhookSubscription -AppId 7 -Id 1 -Active $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -like '*/subscriptions/1' -and $Body.active -eq $false }
        [PSCustomObject]@{ id = 1 }, [PSCustomObject]@{ id = 2 } | Set-HubSpotWebhookSubscription -AppId 7 -Active $true | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/subscriptions/batch/update' -and $Body.inputs.Count -eq 2 -and $Body.inputs[1].active }
    }

    It 'Reads the global or a local journal, one entry or a batch' {
        Get-HubSpotWebhookJournal | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'webhooks-journal/journal/2026-09/latest' -and -not $UseDeveloperApiKey }
        Get-HubSpotWebhookJournal -After abc -Count 50 -Hublet eu1 -PortalId 9 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'https://api-eu1.hubapi.com/webhooks-journal/journal-local/2026-09/batch/abc/next/50' -and $Query.installPortalId -eq 9 }
        Get-HubSpotWebhookJournal -Offset a, b | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/batch/read' -and $Body.inputs.Count -eq 2 }
    }

    It 'Sends only the fields of the journal subscription type' {
        Set-HubSpotWebhookJournalSubscription -Type OBJECT -PortalId 9 -ObjectTypeId 0-1 -Actions CREATE -Properties email | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.subscriptionType -eq 'OBJECT' -and $Body.objectIds.Count -eq 0 -and $Body.properties[0] -eq 'email' -and -not $Body.ContainsKey('listIds') }
    }

    It 'Reads and deletes a new journal filter piped by its filterId' {
        [PSCustomObject]@{ filterId = 5 } | Get-HubSpotWebhookJournalFilter | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'webhooks-journal/subscriptions/2026-09/filters/5' -and -not $Method }
        [PSCustomObject]@{ filterId = 5 } | Remove-HubSpotWebhookJournalFilter -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'webhooks-journal/subscriptions/2026-09/filters/5' -and $Method -eq 'Delete' }
    }

    It 'Requests a snapshot for each piped record in one call' {
        '1', '2' | New-HubSpotWebhookSnapshot -PortalId 9 -ObjectTypeId 0-1 -Properties email | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Body.snapshotRequests.Count -eq 2 -and $Body.snapshotRequests[1].objectId -eq '2' }
    }

    It 'Deletes a journal subscription, or all of an account''s' {
        [PSCustomObject]@{ id = 's' } | Remove-HubSpotWebhookJournalSubscription -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'webhooks-journal/subscriptions/2026-09/s' -and $Method -eq 'Delete' }
        Remove-HubSpotWebhookJournalSubscription -PortalId 9 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'webhooks-journal/subscriptions/2026-09/portals/9' }
    }
} }
