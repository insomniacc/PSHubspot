BeforeDiscovery {
    $ModulePath = Join-Path ($PSScriptRoot | Split-Path -Parent) 'src'
    Import-Module (Join-Path $ModulePath 'PSHubSpot.psd1') -Force -ErrorAction Stop
    $Commands = @(Get-Command -Module PSHubSpot | ForEach-Object { @{ Name = $_.Name } })
}

Describe 'Module' {
    It 'Has a valid manifest' {
        { Test-ModuleManifest (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -ErrorAction Stop } | Should -Not -Throw
    }

    It 'Exports every public function and no private ones' {
        $Public = (Get-ChildItem (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/Public') -Recurse -Filter *.ps1).BaseName
        (Get-Command -Module PSHubSpot).Name | Sort-Object | Should -Be ($Public | Sort-Object)
    }

    It '<Name> has a synopsis, description and example' -ForEach $Commands {
        $Help = Get-Help $Name -Full
        $Help.Synopsis | Should -Not -BeLike "*$Name*"
        $Help.description | Should -Not -BeNullOrEmpty
        $Help.examples.example | Should -Not -BeNullOrEmpty
    }

    It '<Name> uses an approved verb' -ForEach $Commands {
        (Get-Verb).Verb | Should -Contain ($Name -split '-')[0]
    }
}
