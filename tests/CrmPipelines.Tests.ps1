#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'CrmSchemasPipelinesOwners' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Lists schemas, or reads given ones in one batch' {
        (Get-HubSpotSchema -Archived).id | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm-object-schemas/2026-09/schemas' -and $Query.archived -and $Query.includePropertyDefinitions -eq $false }
        Get-HubSpotSchema -ObjectType 2-1, 2-2 -IncludeProperties | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm-object-schemas/2026-09/schemas/batch/read' -and $Body.inputs.Count -eq 2 -and $Body.includePropertyDefinitions }
    }

    It 'Creates a schema with arrays even for single values' {
        New-HubSpotSchema -Name cars -SingularLabel Car -PluralLabel Cars -Properties @{ name = 'vin' } -RequiredProperties vin | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.labels.plural -eq 'Cars' -and $Body.properties -is [array] -and $Body.requiredProperties -is [array] -and -not $Body.ContainsKey('description') }
    }

    It 'Updates a schema, clearing the description on an empty string' {
        Set-HubSpotSchema -ObjectType 2-1 -PluralLabel Vehicles -Description '' -SearchableProperties vin | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.clearDescription -and $Body.labels.plural -eq 'Vehicles' -and -not $Body.labels.ContainsKey('singular') -and $Body.searchableProperties[0] -eq 'vin' }
    }

    It 'Purges an archived schema' {
        Remove-HubSpotSchema -ObjectType 2-1 -Purge -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'crm-object-schemas/2026-09/schemas/2-1' -and $Query.archived }
    }

    It 'Manages schema associations' {
        New-HubSpotSchemaAssociation -ObjectTypeId 2-1 -ToObjectTypeId 0-3 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm-object-schemas/2026-09/schemas/2-1/associations' -and $Body.toObjectTypeId -eq '0-3' }
        Remove-HubSpotSchemaAssociation -ObjectType 2-1 -AssociationId 9 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'crm-object-schemas/2026-09/schemas/2-1/associations/9' }
    }

    It 'Patches a pipeline, or replaces it when given stages' {
        Set-HubSpotPipeline -ObjectType deals -PipelineId 5 -Label L | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'crm/pipelines/2026-09/deals/5' -and @($Body.Keys) -join ',' -eq 'label' -and $Query.validateReferencesBeforeDelete -eq $false }
        Set-HubSpotPipeline -ObjectType deals -PipelineId 5 -Label L -DisplayOrder 0 -Stages @{ label = 's' } -ValidateUsage | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Body.stages.Count -eq 1 -and $Body.displayOrder -eq 0 -and $Query.validateDealStageUsagesBeforeDelete }
    }

    It 'Returns pipelines and stages' {
        (Get-HubSpotPipeline -ObjectType tickets).id | Should -Be 'r'
        (Get-HubSpotPipelineStage -ObjectType tickets -PipelineId 0 -StageId 1).id | Should -Be '1'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/pipelines/2026-09/tickets/0/stages/1' }
        Get-HubSpotPipelineAudit -ObjectType deals -PipelineId default -StageId won | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/pipelines/2026-09/deals/default/stages/won/audit' }
    }

    It 'Always sends stage metadata, as the API requires it' {
        Set-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId 1 -Label L | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.metadata -is [hashtable] -and $Body.label -eq 'L' -and -not $Body.ContainsKey('displayOrder') }
    }

    It 'Uses PATCH for rules, PUT with -Replace' {
        Set-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default -Rules @{ objectCreationRule = @{ pipelineStageIds = @('a') } } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'crm/pipelines-rules/2026-09/0-3/default' }
        Set-HubSpotPipelineRule -ObjectTypeId 0-3 -PipelineId default -Rules @{} -Replace | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' }
        Start-HubSpotPipelineApproval -ObjectTypeId 0-3 -PipelineId default -ObjectId 7 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/pipelines-rules/2026-09/0-3/default/approvals/start' -and $Body.objectId -eq 7 }
    }

    It 'Lists owners 500 at a time, or gets one by user ID' {
        Get-HubSpotOwner -Email a@b.c | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/owners/2026-09' -and $Query.limit -eq 500 -and $Query.email -eq 'a@b.c' -and $Paginate }
        Get-HubSpotOwner -Id 3 -IdProperty userId | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/owners/2026-09/3' -and $Query.idProperty -eq 'userId' }
    }
}}
