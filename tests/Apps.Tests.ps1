#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Apps' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @(1); flagsForApp = @('f'); portalFlagStates = @('s'); fetch = @{ objectTypes = @(@{ name = 'contacts' }) } } }
    }

    It 'Uses the developer API key for app settings' {
        Get-HubSpotCallingExtension -AppId 5 -Type ChannelConnection | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/calling/2026-09/5/settings/channel-connection' -and $UseDeveloperApiKey }
    }

    It 'Sends only the given calling settings, creating them with -New' {
        Set-HubSpotCallingExtension -AppId 5 -Name n -IsReady $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.name -eq 'n' -and $Body.isReady -eq $false -and $Body.Count -eq 2 }
        Set-HubSpotCallingExtension -AppId 5 -Type Recording -New -Url 'https://r' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -like '*/settings/recording' -and $Body.urlToRetrieveAuthedRecording -eq 'https://r' -and $Body.Count -eq 1 }
    }

    It 'Builds a CRM card from object types and properties' {
        New-HubSpotCrmCard -AppId 5 -Title t -TargetUrl 'https://t' -ObjectType @{ contacts = 'email', 'firstname' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.fetch.objectTypes[0].name -eq 'contacts' -and $Body.fetch.objectTypes[0].propertiesToSend.Count -eq 2 -and $Body.fetch.cardType -eq 'EXTERNAL' -and $Body.display.properties -is [array] }
    }

    It 'Keeps a card''s object types when only its target URL changes' {
        Set-HubSpotCrmCard -AppId 5 -CardId 6 -TargetUrl 'https://n' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.fetch.targetUrl -eq 'https://n' -and $Body.fetch.objectTypes[0].name -eq 'contacts' -and -not $Body.ContainsKey('display') }
    }

    It 'Sets feature flag states in accounts in one batch' {
        Set-HubSpotAppFeatureFlag -AppId 5 -FlagName f -PortalId 1, 2 -State ON | Should -Be 's'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'feature-flags/2026-09/5/flags/f/portals/batch/upsert' -and $Body.portalStates.Count -eq 2 -and $Body.portalStates[1].flagState -eq 'ON' }
        Remove-HubSpotAppFeatureFlag -AppId 5 -FlagName f -PortalId 1 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/portals/batch/delete' -and $Body.portalIds[0] -eq 1 }
    }

    It 'Needs -FlagName for account states' {
        { Get-HubSpotAppFeatureFlag -AppId 5 -Account } | Should -Throw '*-FlagName*'
        Get-HubSpotAppFeatureFlag -AppId 5 | Should -Be 'f'
    }

    It 'Sets video conferencing URLs with PUT' {
        Set-HubSpotVideoConferencingExtension -AppId 5 -CreateMeetingUrl 'https://c' -UserVerifyUrl 'https://u' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Body.createMeetingUrl -eq 'https://c' -and $Body.userVerifyUrl -eq 'https://u' -and -not $Body.ContainsKey('deleteMeetingUrl') }
    }

    It 'Reads CRM cards, a sample response, or the app''s list' {
        Get-HubSpotCrmCard -SampleResponse | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/cards-dev/2026-09/sample-response' -and $UseDeveloperApiKey }
        Get-HubSpotCrmCard -AppId 5 -CardId 7 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/cards-dev/2026-09/5/7' -and $UseDeveloperApiKey }
        Get-HubSpotCrmCard -AppId 5 | Should -Be 1
    }

    It 'Moves legacy CRM card views to an app card' {
        Move-HubSpotCrmCardView -AppId 5 -LegacyCrmCardId 1 -AppCardId 2 -TabAppCardId 3 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/cards-dev/2026-09/5/views/migrate' -and $Body.tabAppCardId -eq 3 -and -not $Body.ContainsKey('helpdeskAppCardId') -and $Body.allowDuplicateAppCardIds -eq $false -and $UseDeveloperApiKey }
    }

    It 'Deletes calling extension settings or the channel connection' {
        Remove-HubSpotCallingExtension -AppId 5 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/calling/2026-09/5/settings' -and $Method -eq 'Delete' }
        Remove-HubSpotCallingExtension -AppId 5 -Type ChannelConnection -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/extensions/calling/2026-09/5/settings/channel-connection' }
    }
}}
