#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'CrmMisc' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Picks the limits path, and unwraps results' {
        (Get-HubSpotLimit AssociationRecords -FromObjectTypeId 0-1).id | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/limits/2026-09/associations/records/0-1/to' }
        Get-HubSpotLimit AssociationRecords -FromObjectTypeId 0-1 -ToObjectTypeId 0-2 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/limits/2026-09/associations/records/0-1/0-2' }
        Get-HubSpotLimit AssociationLabels -FromObjectTypeId 0-1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/limits/2026-09/associations/labels' -and $Query.fromObjectTypeId -eq '0-1' }
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ limit = 10 } }
        (Get-HubSpotLimit CustomObjectTypes).limit | Should -Be 10
    }

    It 'Has forecasts as a read-only object type' {
        Get-Command Get-HubSpotForecast, Search-HubSpotForecast | Should -HaveCount 2
        Get-Command New-HubSpotForecast -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
    }

    It 'Reads deal splits of piped deals in one batch, and upserts splits' {
        [PSCustomObject]@{ id = '7' }, [PSCustomObject]@{ id = '8' } | Get-HubSpotDealSplit | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'deal-splits/2026-09/batch/read' -and $Body.inputs.Count -eq 2 }
        Set-HubSpotDealSplit -DealId 7 -Splits @{ ownerId = 1; percentage = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'deal-splits/2026-09/batch/upsert' -and $Body.inputs[0].id -eq 7 -and $Body.inputs[0].splits.Count -eq 1 }
    }

    It 'Returns forecast types unwrapped, or one by ID' {
        (Get-HubSpotForecastType)[0].id | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'forecast-settings/2026-09/forecast-types' }
        (Get-HubSpotForecastType -ForecastTypeId 0).id | Should -Be '1'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'forecast-settings/2026-09/forecast-types/0' }
    }

    It 'Sends forecast submission dates as epoch milliseconds' {
        Get-HubSpotForecastSubmission -After ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.occurredAfter -eq 1767225600000 -and -not $Query.ContainsKey('occurredBefore') -and $Paginate }
    }

    It 'Creates and updates task series' {
        New-HubSpotTaskSeries -TaskId 5 -RepeatInterval 'FREQ=DAILY' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.taskId -eq 5 -and $Body.series.repeatInterval -eq 'FREQ=DAILY' -and $Body.properties -is [hashtable] }
        Set-HubSpotTaskSeries -TaskId 5 -RepeatStatus PAUSED | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.series.repeatStatus -eq 'PAUSED' -and -not $Body.ContainsKey('properties') }
    }

    It 'Sends one timeline event alone, several in a batch' {
        New-HubSpotTimelineEvent -EventTypeName e -Email a@b.c -Properties @{ p = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'integrators/timeline/2026-09/events' -and $Body.email -eq 'a@b.c' -and $Body.id -and -not $Body.ContainsKey('objectId') }
        @{ eventTypeName = 'e'; id = '1' }, @{ eventTypeName = 'e'; id = '2' } | New-HubSpotTimelineEvent | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'integrators/timeline/2026-09/events/batch' -and $Body.inputs.Count -eq 2 }
    }

    It 'Resolves timeline event types with the developer API key' {
        Resolve-HubSpotTimelineEventType -DeveloperSymbol d -ProjectName p | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $UseDeveloperApiKey -and $Body.developerSymbol -eq 'd' }
    }

    It 'Builds inbound calls with phone number objects' {
        New-HubSpotInboundCall -ExternalCallId x -FromNumber '+1' -ToNumber '+2' -Status COMPLETED -RecipientUserId 3 -NoEngagement | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.fromNumber.e164Number -eq '+1' -and $Body.potentialRecipientUserIds[0] -eq 3 -and $Body.createEngagement -eq $false -and -not $Body.ContainsKey('durationSeconds') }
    }

    It 'Updates the given object tag settings, or replaces them all' {
        Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 4 -Color RED -Description '' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.color -eq 'RED' -and $Body.ContainsKey('description') -and $null -eq $Body.description -and -not $Body.ContainsKey('name') -and -not $Body.ContainsKey('filterPipelineIds') }
        Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 4 -Name n -Color RED -FilterBranch @{} -Replace | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'crm/object-tags/2026-09/0-3/4' -and $Body.filterPipelineIds -is [array] -and $Body.filterPipelineIds.Count -eq 0 }
    }

    It 'Creates an object tag with defaults' {
        New-HubSpotObjectTag -ObjectTypeId 0-3 -Name t -Color RED -FilterBranch @{ filterBranchType = 'OR' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/object-tags/2026-09/0-3' -and $Body.displayOrder -eq 0 -and $Body.filterPipelineIds.Count -eq 0 -and -not $Body.ContainsKey('description') }
    }
}}
