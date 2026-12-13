#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Events' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ name = 'n'; eventTypes = @('e1') } }
    }

    It 'Filters events by object and event properties' {
        Get-HubSpotEvent -ObjectType contact -ObjectPropertyFilter @{ email = 'a@b' } -PropertyFilter @{ plan = 'pro' } -OccurredAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'events/event-occurrences/2026-09' -and $Paginate -and $Query['objectProperty.email'] -eq 'a@b' -and $Query['property.plan'] -eq 'pro' -and $Query.occurredAfter -eq '2026-01-01T00:00:00.0000000Z' }
    }

    It 'Creates a definition with default properties and custom matching' {
        New-HubSpotEventDefinition -Label L -Properties @{ label = 'P'; type = 'string' } -CustomMatching @{ eventPropertyName = 'a'; targetObjectPropertyName = 'b' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.includeDefaultProperties -and $Body.propertyDefinitions.Count -eq 1 -and $Body.customMatchingId.primaryObjectRule.eventPropertyName -eq 'a' -and -not $Body.ContainsKey('name') }
    }

    It 'Always sends propertyOrder when updating a definition' {
        Set-HubSpotEventDefinition -Name n -Description d | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.propertyOrder.Count -eq 0 -and $Body.description -eq 'd' -and -not $Body.ContainsKey('label') }
    }

    It 'Sends one event directly and piped events in batches of 500' {
        Send-HubSpotEvent -EventName e -Email a@b -Properties @{ x = 1 }
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'events/2026-09/send' -and $Body.email -eq 'a@b' -and -not $Body.ContainsKey('occurredAt') }
        1..501 | ForEach-Object { [PSCustomObject]@{ EventName = 'e'; ObjectId = "$_" } } | Send-HubSpotEvent
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'events/2026-09/send/batch' -and $Body.inputs.Count -eq 500 }
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'events/2026-09/send/batch' -and $Body.inputs.Count -eq 1 }
    }

    It 'Reads event definitions by name or searches them' {
        Get-HubSpotEventDefinition e | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'events/2026-09/event-definitions/e' }
        Get-HubSpotEventDefinition -Search s -IncludeProperties | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'events/2026-09/event-definitions' -and $Query.searchString -eq 's' -and $Query.includeProperties -and $Paginate }
    }

    It 'Adds and updates event definition properties, sending only given settings' {
        New-HubSpotEventDefinitionProperty e -Label L -Type string | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'events/2026-09/event-definitions/e/property' -and $Body.type -eq 'string' -and -not $Body.ContainsKey('name') }
        Set-HubSpotEventDefinitionProperty e p -Label L -Hidden $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'events/2026-09/event-definitions/e/property/p' -and $Method -eq 'Patch' -and $Body.ContainsKey('hidden') -and $Body.hidden -eq $false -and $Body.Keys.Count -eq 2 }
    }
} }
