#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'CrmProperties' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @([PSCustomObject]@{ name = 'p' }) } }
    }

    It 'Lists properties, or reads named ones in one batch' {
        (Get-HubSpotProperty -ObjectType contacts -DataSensitivity sensitive).name | Should -Be 'p'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts' -and $Query.dataSensitivity -eq 'sensitive' }
        Get-HubSpotProperty -ObjectType contacts -Name email, firstname | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts/batch/read' -and $Body.inputs.Count -eq 2 -and $Body.inputs[1].name -eq 'firstname' -and $Body.archived -eq $false }
    }

    It 'Creates a property with options and extra settings' {
        New-HubSpotProperty -ObjectType deals -Name p -Label P -Type enumeration -FieldType select -GroupName g -Options @{ label = 'A'; value = 'a' } -Settings @{ hasUniqueValue = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/properties/2026-09/deals' -and $Body.options[0].value -eq 'a' -and $Body.hasUniqueValue -and $Body.fieldType -eq 'select' }
    }

    It 'Creates piped definitions in one batch' {
        @{ name = 'a' }, @{ name = 'b' } | New-HubSpotProperty -ObjectType contacts | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts/batch/create' -and $Body.inputs.Count -eq 2 }
    }

    It 'Updates only the given settings' {
        Set-HubSpotProperty -ObjectType contacts -Name p -Label 'New' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'crm/properties/2026-09/contacts/p' -and @($Body.Keys) -join ',' -eq 'label' }
    }

    It 'Archives piped properties in one batch' {
        [PSCustomObject]@{ name = 'a' }, [PSCustomObject]@{ name = 'b' } | Remove-HubSpotProperty -ObjectType contacts -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts/batch/archive' -and $Body.inputs.Count -eq 2 }
    }

    It 'Manages property groups' {
        New-HubSpotPropertyGroup -ObjectType contacts -Name g -Label G | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'crm/properties/2026-09/contacts/groups' -and $Body.displayOrder -eq -1 }
        Set-HubSpotPropertyGroup -ObjectType contacts -Name g -DisplayOrder 0 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'crm/properties/2026-09/contacts/groups/g' -and $Body.displayOrder -eq 0 }
        Remove-HubSpotPropertyGroup -ObjectType contacts -Name g -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'crm/properties/2026-09/contacts/groups/g' }
    }

    It 'Sets a validation rule, sending normalization only when asked' {
        Set-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name p -RuleType MAX_LENGTH -RuleArguments 20 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'crm/property-validations/2026-09/0-1/p/rule-type/MAX_LENGTH' -and $Body.ruleArguments[0] -eq '20' -and -not $Body.ContainsKey('shouldApplyNormalization') }
    }

    It 'Requires -Name with -RuleType' {
        { Get-HubSpotPropertyValidation -ObjectTypeId 0-1 -RuleType REGEX } | Should -Throw '*-Name*'
    }

    It 'Reads property groups, or an app''s media bridge groups with the developer key' {
        (Get-HubSpotPropertyGroup -ObjectType contacts).name | Should -Be 'p'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts/groups' -and -not $UseDeveloperApiKey }
        Get-HubSpotPropertyGroup -ObjectType a7_Videos -Name g -AppId 7 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/7/properties/a7_Videos/groups/g' -and $UseDeveloperApiKey }
    }
}}
