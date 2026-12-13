[CmdletBinding(DefaultParameterSetName = 'Default')]
param(
    [switch]
    #Runs PSScriptAnalyzer and the Pester tests (excluding end-to-end tests)
    $Test,
    [switch]
    #Runs the end-to-end tests in tests/E2E against a live HubSpot account (see the PSHUBSPOT_E2E_* environment variables in tests/E2E/PSHubSpot.E2E.Tests.ps1)
    $EndToEnd,
    [switch]
    #Regenerates docs/functions with platyPS
    $Documentation,
    [switch]
    #Builds GitHub wiki pages from README.md, docs/UserGuide.md and docs/functions into ./wiki
    $Wiki,
    [Parameter(ParameterSetName = 'Bump')]
    [ValidateSet('Major', 'Minor', 'Patch')]
    [string]
    $BumpVersion = 'Patch',
    [Parameter(ParameterSetName = 'Specific')]
    [version]
    $SpecificVersion
)

$ProjectName = 'PSHubSpot'
$ModulePath = Join-Path $PSScriptRoot 'src'
$DocsPath = Join-Path $PSScriptRoot 'docs'

function Invoke-TestRun([string]$Path, [string[]]$ExcludeTag, [string]$Verbosity){
    Import-Module Pester -MinimumVersion '5.5.0' -ErrorAction Stop
    $Configuration = New-PesterConfiguration
    $Configuration.Run.Path = $Path
    $Configuration.Run.PassThru = $true
    $Configuration.Filter.ExcludeTag = $ExcludeTag
    $Configuration.Output.Verbosity = $Verbosity
    $Configuration.TestResult.Enabled = $true
    $Configuration.TestResult.OutputFormat = 'NUnitXml'
    $Configuration.TestResult.OutputPath = Join-Path $PSScriptRoot 'TestResults.xml'
    $Results = Invoke-Pester -Configuration $Configuration
    if($Results.FailedCount -gt 0 -or $Results.FailedContainersCount -gt 0){
        Throw "$($Results.FailedCount) tests and $($Results.FailedContainersCount) test files failed"
    }
}

if($Test){
    if(-not (Get-Module -ListAvailable PSScriptAnalyzer)){ Throw "PSScriptAnalyzer is not installed, use 'Install-Module PSScriptAnalyzer'" }
    $AnalyzerSettings = @{
        Severity = 'Error', 'Warning'
        #? The module must stay compatible with Windows PowerShell 5.1
        Rules    = @{ PSUseCompatibleSyntax = @{ Enable = $true; TargetVersions = '5.1', '7.0' } }
    }
    $AnalyzerResults = Invoke-ScriptAnalyzer -Path $ModulePath -Recurse -Settings $AnalyzerSettings
    if($AnalyzerResults){
        $AnalyzerResults | Format-Table -AutoSize -Wrap | Out-String -Width 200 | Write-Host
        Throw 'PSScriptAnalyzer found warnings or errors'
    }
    Write-Host 'PSScriptAnalyzer checks passed' -ForegroundColor Green
    Invoke-TestRun -Path (Join-Path $PSScriptRoot 'tests') -ExcludeTag 'E2E' -Verbosity 'Normal'
}

if($EndToEnd){
    if(-not $env:PSHUBSPOT_E2E_ACCESSTOKEN){ Throw 'Set PSHUBSPOT_E2E_ACCESSTOKEN to run the end-to-end tests' }
    Invoke-TestRun -Path (Join-Path $PSScriptRoot 'tests/E2E') -Verbosity 'Detailed'
}

if($Documentation){
    Import-Module platyPS -ErrorAction Stop
    #? The manifest lists every public function explicitly (faster command discovery than a wildcard)
    Update-ModuleManifest -Path (Join-Path $ModulePath "$ProjectName.psd1") -FunctionsToExport @((Get-ChildItem (Join-Path $ModulePath 'Public') -Recurse -Filter *.ps1).BaseName | Sort-Object)
    Import-Module (Join-Path $ModulePath "$ProjectName.psd1") -Force
    $FunctionDocs = Join-Path $DocsPath 'functions'
    if(Test-Path $FunctionDocs){ Remove-Item $FunctionDocs -Recurse -Force }
    [void](New-Item $FunctionDocs -ItemType Directory)

    foreach($Command in Get-Command -Module $ProjectName -CommandType Function){
        [void](New-MarkdownHelp -Command $Command.Name -OutputFolder $FunctionDocs -Encoding ([System.Text.Encoding]::UTF8) -OnlineVersionUrl "https://github.com/insomniacc/PSHubSpot/wiki/$($Command.Name)" -UseFullTypeName -Force)
    }

    foreach($File in Get-ChildItem $FunctionDocs -Filter *.md){
        $Command = Get-Command $File.BaseName
        $Doc = [System.IO.File]::ReadAllText($File.FullName) -replace "\r\n", "`n"
        $Doc = $Doc -replace "(## .*PUTS\n\n)### ", '$1'
        $Doc = $Doc -replace "(### EXAMPLE \d+)\n``````\n", "`$1`n``````powershell`n"
        #? Object specific commands inherit their parameters from a template function, platyPS cannot read those descriptions
        $Template = if($Command.Definition -match 'Import-HubSpotTemplateParameter (\S+)'){ $Matches[1] }
        $Doc = [regex]::Replace($Doc, '\{\{ ?Fill (\w+) Description ?\}\}', {
            param($Match)
            $Name = $Match.Groups[1].Value
            if($Name -eq 'ProgressAction'){ 'Determines how PowerShell responds to progress updates (common parameter).' }
            elseif($Template){ (Get-Help $Template -Parameter $Name).description.Text -join ' ' }
            else{ $Match.Value }
        })
        [System.IO.File]::WriteAllText($File.FullName, $Doc, [System.Text.UTF8Encoding]::new($false))
    }

    $Unfilled = Select-String -Path (Join-Path $FunctionDocs '*.md') -Pattern '\{\{ ?Fill'
    if($Unfilled){ Write-Warning "$(@($Unfilled).Count) descriptions are missing:`n$($Unfilled -join "`n")" }
}

if($Wiki){
    #? docs/ stays the source of truth: Home is the README, one page per UserGuide section and per command, a Commands index and a sidebar
    $WikiPath = Join-Path $PSScriptRoot 'wiki'
    if(Test-Path $WikiPath){ Remove-Item $WikiPath -Recurse -Force }
    [void](New-Item $WikiPath -ItemType Directory)
    function Write-WikiPage([string]$Name, [string]$Text){
        $Text = $Text -replace '\]\((?:\.\./|docs/)?functions/([\w-]+)\.md\)', ']($1)' -replace '\]\(docs/UserGuide\.md#([\w-]+)\)', ']($1)'
        #? The wiki is its own repo, so images in docs/ are linked from main
        $Text = $Text -replace '\]\(docs/([^)]+\.(?:png|jpe?g|gif|svg))\)', '](https://raw.githubusercontent.com/insomniacc/PSHubspot/main/docs/$1)'
        [System.IO.File]::WriteAllText((Join-Path $WikiPath "$Name.md"), $Text.Trim() + "`n", [System.Text.UTF8Encoding]::new($false))
    }

    Write-WikiPage 'Home' ([System.IO.File]::ReadAllText((Join-Path $PSScriptRoot 'README.md')))
    #? A page per top level heading, ignoring '#' comment lines inside code blocks
    $Sections = [ordered]@{}
    $InCode = $false
    foreach($Line in [System.IO.File]::ReadAllLines((Join-Path $DocsPath 'UserGuide.md'))){
        if($Line -match '^\s*```'){ $InCode = -not $InCode }
        if(-not $InCode -and $Line -match '^# (.+)'){ $Title = $Matches[1].Trim(); $Sections[$Title] = @() }
        $Sections[$Title] += $Line
    }
    $Guide = foreach($Title in $Sections.Keys){
        $Page = ($Title -replace '[^A-Za-z0-9]+', '-').Trim('-')
        Write-WikiPage $Page ($Sections[$Title] -join "`n")
        "- [$Title]($Page)"
    }

    $Commands = Get-ChildItem (Join-Path $DocsPath 'functions') -Filter *.md
    foreach($File in $Commands){
        Write-WikiPage $File.BaseName (([System.IO.File]::ReadAllText($File.FullName)) -replace '(?s)^---.*?---\s*', '' -replace "^# $($File.BaseName)\s*", '')
    }

    Import-Module (Join-Path $ModulePath "$ProjectName.psd1") -Force
    #? Commands grouped by the API folder they live in, e.g crm/objects/contacts
    $Index = foreach($Group in Get-ChildItem (Join-Path $ModulePath 'Public') -Recurse -Filter *.ps1 | Group-Object { ($_.DirectoryName.Substring((Join-Path $ModulePath 'Public').Length) -replace '\\', '/').Trim('/') } | Sort-Object Name){
        "## $(if($Group.Name){ $Group.Name }else{ 'General' })"
        foreach($File in $Group.Group | Sort-Object BaseName){
            "- [$($File.BaseName)]($($File.BaseName)): $((Get-Help $File.BaseName -ErrorAction SilentlyContinue).Synopsis)"
        }
        ''
    }
    Write-WikiPage 'Commands' ($Index -join "`n")
    Write-WikiPage '_Sidebar' ((@('**[Home](Home)**', '', '**User Guide**') + $Guide + @('', '**[Commands](Commands)**')) -join "`n")
    Write-Host "Wiki pages written to $WikiPath ($(@(Get-ChildItem $WikiPath).Count) pages)"
}

if($PSCmdlet.ParameterSetName -in 'Bump', 'Specific'){
    $ManifestPath = Join-Path $ModulePath "$ProjectName.psd1"
    $Version = (Test-ModuleManifest $ManifestPath -ErrorAction Stop).Version
    $NewVersion = if($PSCmdlet.ParameterSetName -eq 'Specific'){ $SpecificVersion }else{
        switch($BumpVersion){
            'Major' { [version]::new($Version.Major + 1, 0, 0) }
            'Minor' { [version]::new($Version.Major, $Version.Minor + 1, 0) }
            'Patch' { [version]::new($Version.Major, $Version.Minor, $Version.Build + 1) }
        }
    }
    Update-ModuleManifest -Path $ManifestPath -ModuleVersion $NewVersion
}
