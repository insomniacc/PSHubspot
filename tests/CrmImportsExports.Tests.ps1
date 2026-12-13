#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'CrmImportsExports' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1' } }
        $Csv = Join-Path $TestDrive 'people.xlsx'
        Set-Content -Path $Csv -Value 'x'
    }

    It 'Builds an import request from a column mapping' {
        New-HubSpotImport -Path $Csv -ObjectTypeId 0-1 -ColumnMapping @{ 'Email' = 'email' } -DateFormat DAY_MONTH_YEAR | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter {
            $Request = $Form.importRequest
            $Uri -eq 'crm/imports/2026-09' -and $Form.files[0].Name -eq 'people.xlsx' -and $Request.name -eq 'people.xlsx' -and $Request.importOperations['0-1'] -eq 'UPSERT' -and
            $Request.files[0].fileFormat -eq 'SPREADSHEET' -and $Request.files[0].fileImportPage.columnMappings[0].propertyName -eq 'email' -and $Request.dateFormat -eq 'DAY_MONTH_YEAR'
        }
    }

    It 'Sends a given import request as it is' {
        New-HubSpotImport -Path $Csv -Request @{ name = 'mine' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Form.importRequest.name -eq 'mine' -and @($Form.importRequest.Keys).Count -eq 1 }
    }

    It 'Fails before calling HubSpot when a file is missing' {
        { New-HubSpotImport -Path (Join-Path $TestDrive 'missing.csv') -ObjectTypeId 0-1 -ColumnMapping @{} } | Should -Throw
        Should -Invoke Invoke-HubSpotRestMethod -Times 0 -Exactly
    }

    It 'Lists imports and their errors page by page' {
        Get-HubSpotImportError -ImportId 1 -IncludeRowData | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/imports/2026-09/1/errors' -and $Query.includeRowData -and -not $Query.includeErrorMessage -and $Paginate }
        Stop-HubSpotImport -ImportId 1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'crm/imports/2026-09/1/cancel' }
    }

    It 'Exports a filtered view, or a list' {
        Start-HubSpotExport -ObjectType contacts -Properties email -Filter @{ propertyName = 'email'; operator = 'HAS_PROPERTY' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.exportType -eq 'VIEW' -and $Body.publicCrmSearchRequest.filters[0].propertyName -eq 'email' -and $Body.objectProperties -is [array] -and -not $Body.ContainsKey('listId') }
        Start-HubSpotExport -ObjectType contacts -Properties email -ListId 4 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.exportType -eq 'LIST' -and $Body.listId -eq '4' -and -not $Body.ContainsKey('publicCrmSearchRequest') }
    }

    It 'Gets an export or its status' {
        Get-HubSpotExport -ExportId 5 -Status | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/exports/2026-09/export/async/tasks/5/status' }
    }
}}
