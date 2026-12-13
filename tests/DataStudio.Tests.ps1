#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Data Studio' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ datasourceId = '1' } }
    }

    It 'Creates a file data source with its columns in order' {
        New-HubSpotDataSource -File ([System.IO.FileInfo](Join-Path $TestDrive 'data.csv')) -Column ([ordered]@{ b = 'STRING'; a = 'INTEGER' }) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'data-studio/data-source/2026-09' -and $Form.file.Name -eq 'data.csv' -and $Form.request.datasourceType -eq 'FILE' -and $Form.request.config.file.columns[0].name -eq 'b' -and -not $Form.request.ContainsKey('datasourceName') }
    }

    It 'Creates a JSON data source with a record ID' {
        New-HubSpotDataSource -Name n -Column @{ id = 'INTEGER' } -RecordId id -Data @{ id = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/json' -and $Body.datasourceName -eq 'n' -and $Body.config.json.recordId -eq 'id' -and $Body.config.json.data.Count -eq 1 }
    }

    It 'Renames, or uploads a file without a request' {
        Set-HubSpotDataSource -Id 1 -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.datasourceName -eq 'n' }
        Set-HubSpotDataSource -Id 1 -File ([System.IO.FileInfo](Join-Path $TestDrive 'data.csv')) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Form.file -and -not $Form.ContainsKey('request') }
    }

    It 'Pushes piped records in batches of 100,000' {
        1..100001 | ForEach-Object { @{ id = $_ } } | Add-HubSpotDataSourceRecord -Id 1
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/data-push' -and $Body.data.Count -eq 100000 }
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/data-push' -and $Body.data.Count -eq 1 }
    }
} }
