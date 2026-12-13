#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Files' {
    BeforeAll {
        $LocalFile = Get-Item $PSCommandPath
    }
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = 't1'; status = 'COMPLETE'; file = [PSCustomObject]@{ id = 'f' } } }
        Mock Invoke-HubSpotWebRequest {}
        Mock Start-Sleep {}
    }

    It 'Searches files with filters, or reads them by ID or escaped path' {
        Get-HubSpotFile -FolderId 1, 2 -Type IMG -CreatedAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -Filter @{ sizeGte = 5 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/files/search' -and $Paginate -and $Query.parentFolderIds.Count -eq 2 -and $Query.type -eq 'IMG' -and $Query.createdAtGte -eq '2026-01-01T00:00:00.0000000Z' -and $Query.sizeGte -eq 5 }
        (Get-HubSpotFile -Path '/my images/a b.png').id | Should -Be 'f'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/files/stat/my%20images/a%20b.png' }
    }

    It 'Uploads into a folder, private by default, with extra options' {
        $LocalFile | New-HubSpotFile -FolderPath /images -Options @{ overwrite = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Form.file -eq $LocalFile -and $Form.folderPath -eq '/images' -and $Form.options.access -eq 'PRIVATE' -and $Form.options.overwrite -and -not $Form.ContainsKey('fileName') }
    }

    It 'Patches the given settings, or replaces the content with options' {
        Set-HubSpotFile -Id 5 -Name n -IsUsableInContent $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.name -eq 'n' -and $Body.isUsableInContent -eq $false -and $Body.clearExpires -eq $false -and -not $Body.ContainsKey('access') }
        Set-HubSpotFile -Id 5 -File $LocalFile | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Form.options -is [hashtable] -and $Form.options.Count -eq 0 }
    }

    It 'Deletes or GDPR deletes files' {
        Remove-HubSpotFile -Id 5, 6 -GDPR -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Method -eq 'Delete' -and $Uri -like 'files/2026-09/files/?/gdpr-delete' }
    }

    It 'Downloads a file' {
        Save-HubSpotFile -Id 5 -OutFile ./x
        Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Uri -eq 'files/2026-09/files/5/download' -and $OutFile -eq './x' }
    }

    It 'Imports from a URL and waits for the result' {
        (Import-HubSpotFile -Url 'https://x/a.png' -FolderId 1 -Wait).status | Should -Be 'COMPLETE'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/files/import-from-url/async' -and $Body.access -eq 'PRIVATE' -and $Body.overwrite -eq $false -and $Body.folderId -eq 1 }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/files/import-from-url/async/tasks/t1/status' }
    }

    It 'Updates folders directly or in the background' {
        Set-HubSpotFileFolder -Id 5 -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'files/2026-09/folders/5' }
        Set-HubSpotFileFolder -Id 5 -Name n -Async -Wait | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/folders/update/async' -and $Body.id -eq 5 -and $Body.name -eq 'n' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/folders/update/async/tasks/t1/status' }
        Remove-HubSpotFileFolder -Path '/a b/c' -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'files/2026-09/folders/a%20b/c' }
    }

    It 'Reads folders by ID, escaped path, or search filters' {
        Get-HubSpotFileFolder 1, 2 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Uri -like 'files/2026-09/folders/?' }
        Get-HubSpotFileFolder -Path '/My Folder/sub/' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/folders/My%20Folder/sub' }
        Get-HubSpotFileFolder -Name n -Filter @{ createdAtGte = 5 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/folders/search' -and $Query.name -eq 'n' -and $Query.createdAtGte -eq 5 -and $Paginate }
    }

    It 'Gets a signed URL with only the given options' {
        Get-HubSpotFileSignedUrl 1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'files/2026-09/files/1/signed-url' -and -not $Query.ContainsKey('expirationSeconds') -and -not $Query.ContainsKey('upscale') }
        Get-HubSpotFileSignedUrl 1 -ExpirationSeconds 60 -Size thumb -Upscale | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.expirationSeconds -eq 60 -and $Query.size -eq 'thumb' -and $Query.upscale }
    }
} }
