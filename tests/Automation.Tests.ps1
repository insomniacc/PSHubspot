#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Sequences' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; sequence = [PSCustomObject]@{ id = 's' } } }
    }

    It 'Reads the service account''s sequences, or a user''s with -UserId' {
        Get-HubSpotSequence -Name 'Follow' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/sequences/2026-09/serviceaccounts/sequences' -and $Paginate -and $Query.name -eq 'Follow' -and -not $Query.userId }
        Get-HubSpotSequence 5 -UserId 9 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/sequences/2026-09/5' -and $Query.userId -eq 9 }
    }

    It 'Returns the created sequence and deletes with -Force overriding enrollments' {
        (New-HubSpotSequence -Name n -Steps @{ stepOrder = 0 } -Settings @{ sellingStrategy = 'LEAD_BASED' }).id | Should -Be 's'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.steps.Count -eq 1 -and $Body.dependencies.Count -eq 0 -and $Body.dynamic -eq $false -and -not $Body.ContainsKey('folderId') }
        Remove-HubSpotSequence 5 -Force -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -like '*/serviceaccounts/sequences/5' -and $Query.overrideActiveEnrollment }
    }

    It 'Enrolls piped contacts as the service account or a user' {
        [PSCustomObject]@{ id = 7 } | Add-HubSpotSequenceEnrollment -SequenceId 5 -SenderEmail s@example.com | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/serviceaccounts/enrollments' -and $Body.contactId -eq 7 -and $Body.sequenceId -eq 5 }
        Add-HubSpotSequenceEnrollment 7 -SequenceId 5 -SenderEmail s@example.com -UserId 9 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/sequences/2026-09/enrollments' -and $Query.userId -eq 9 }
    }
} }

InModuleScope PSHubSpot { Describe 'Email templates' {
    It 'Updates only the given fields' {
        Mock Invoke-HubSpotRestMethod {}
        Set-HubSpotEmailTemplate -TemplateId 3 -Subject s
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -like '*/3' -and $Body.Count -eq 1 -and $Body.subject -eq 's' }
    }
} }

InModuleScope PSHubSpot { Describe 'Workflow actions' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @([PSCustomObject]@{ functionType = 'PRE_FETCH_OPTIONS' }) } }
    }

    It 'Uses the developer API key and merges -Properties into the definition' {
        New-HubSpotWorkflowAction -AppId 1 -ActionUrl u -ObjectTypes CONTACT -InputFields @{ isRequired = $true } -Labels @{ en = @{} } -Properties @{ outputFields = @() } -Published | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $UseDeveloperApiKey -and $Uri -eq 'automation/v4/actions/1' -and $Body.published -and $Body.functions.Count -eq 0 -and $Body.ContainsKey('outputFields') }
    }

    It 'Sets the object requirement separately from the definition' {
        Set-HubSpotWorkflowAction 1 2 -RequiresObject $false -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/2/requires-object' -and $Body.requiresObject -eq $false }
        Set-HubSpotWorkflowAction 1 2 -Published $false -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.published -eq $false }
    }

    It 'Sends function source as plain text' {
        Set-HubSpotWorkflowActionFunction 1 2 -FunctionType PRE_ACTION_EXECUTION -Source 'js' -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'automation/v4/actions/1/2/functions/PRE_ACTION_EXECUTION' -and $Body -eq 'js' -and $ContentType -like 'text/plain*' }
        (Get-HubSpotWorkflowActionFunction 1 2).functionType | Should -Be 'PRE_FETCH_OPTIONS'
    }

    It 'Completes one callback, or several in a batch' {
        Complete-HubSpotWorkflowActionCallback -CallbackId c1 -OutputFields @{ a = 1 } -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/actions/callbacks/2026-09/c1/complete' -and $Body.outputFields.a -eq 1 -and -not $Body.ContainsKey('callbackId') -and -not $UseDeveloperApiKey }
        @{ callbackId = 'c1'; outputFields = @{}; typedOutputs = @{} }, @{ callbackId = 'c2'; outputFields = @{}; typedOutputs = @{} } | Complete-HubSpotWorkflowActionCallback -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/actions/callbacks/2026-09/complete' -and $Body.inputs.Count -eq 2 }
    }

    It 'Reads workflow actions and revisions with the developer key' {
        Get-HubSpotWorkflowAction 5 7 -RequiresObject | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7/requires-object' -and $UseDeveloperApiKey }
        Get-HubSpotWorkflowAction 5 7 -Archived | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7' -and $Query.archived -and -not $Paginate }
        Get-HubSpotWorkflowAction 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5' -and $Paginate -and $UseDeveloperApiKey }
        Get-HubSpotWorkflowActionRevision 5 7 -RevisionId 2 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7/revisions/2' -and $UseDeveloperApiKey }
        Get-HubSpotWorkflowActionRevision 5 7 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7/revisions' -and $Paginate }
    }

    It 'Deletes workflow actions and their functions' {
        Remove-HubSpotWorkflowAction 5 7 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7' -and $Method -eq 'Delete' -and $UseDeveloperApiKey }
        Remove-HubSpotWorkflowActionFunction 5 7 -FunctionType PRE_FETCH_OPTIONS -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7/functions/PRE_FETCH_OPTIONS' }
        Remove-HubSpotWorkflowActionFunction 5 7 -FunctionType PRE_FETCH_OPTIONS -FunctionId f -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/v4/actions/5/7/functions/PRE_FETCH_OPTIONS/f' }
    }

    It 'Creates an email template with only the given settings' {
        New-HubSpotEmailTemplate t -Body '<p>b</p>' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/email-templates/2026-09' -and $Body.body -eq '<p>b</p>' -and -not $Body.ContainsKey('subject') -and -not $Body.ContainsKey('folderId') }
    }

    It 'Replaces a sequence with defaults for optional settings' {
        Set-HubSpotSequence 5 -Name n -Steps @{ stepOrder = 0 } -Settings @{ sellingStrategy = 'LEAD_BASED' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'automation/sequences/2026-09/serviceaccounts/sequences/5' -and $Method -eq 'Put' -and $Body.dynamic -eq $false -and $Body.dependencies.Count -eq 0 -and -not $Body.ContainsKey('folderId') }
    }
} }
