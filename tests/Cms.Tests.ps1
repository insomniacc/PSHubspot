#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'HubDB' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Lists published or draft tables with date filters' {
        Get-HubSpotHubDbTable -Draft -UpdatedAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/draft' -and $Paginate -and $Query.updatedAfter -eq '2026-01-01T00:00:00.0000000Z' -and -not $Query.ContainsKey('createdAfter') }
        Get-HubSpotHubDbTable products | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/products' }
    }

    It 'Sends all the settings HubSpot requires when creating a table' {
        New-HubSpotHubDbTable -Name t -Label T -UseForPages | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.useForPages -and $Body.allowPublicApiAccess -eq $false -and $Body.columns.Count -eq 0 -and $Body.dynamicMetaTags -is [hashtable] }
    }

    It 'Lists rows with column filters, or reads piped rows in batches of 100' {
        Get-HubSpotHubDbRow -Table t -Filter @{ price__gt = 5 } -Sort '-price' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/rows' -and $Query.price__gt -eq 5 -and $Query.sort -eq '-price' }
        1..150 | ForEach-Object { [PSCustomObject]@{ id = "$_" } } | Get-HubSpotHubDbRow -Table t -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/rows/draft/batch/read' }
        Get-HubSpotHubDbRow -Table t -RowId 5 -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/rows/5/draft' }
    }

    It 'Creates one row, or piped rows in batches' {
        New-HubSpotHubDbRow -Table t -Values @{ a = 1 } -Path p | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/rows' -and $Body.values.a -eq 1 -and $Body.path -eq 'p' }
        1..101 | ForEach-Object { @{ values = @{ a = $_ } } } | New-HubSpotHubDbRow -Table t | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Uri -like '*/rows/draft/batch/create' }
    }

    It 'Updates or replaces rows, one or in a batch' {
        Set-HubSpotHubDbRow -Table t -RowId 5 -Values @{ a = 1 } -Replace | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'cms/hubdb/2026-09/tables/t/rows/5/draft' -and -not $Body.ContainsKey('id') }
        @{ id = 1; values = @{} }, @{ id = 2; values = @{} } | Set-HubSpotHubDbRow -Table t | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/rows/draft/batch/update' -and $Body.inputs.Count -eq 2 }
    }

    It 'Deletes and clones one row or several' {
        [PSCustomObject]@{ id = 1 }, [PSCustomObject]@{ id = 2 } | Remove-HubSpotHubDbRow -Table t -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/rows/draft/batch/purge' -and $Body.inputs.Count -eq 2 }
        Copy-HubSpotHubDbRow -Table t -RowId 1 -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/rows/1/draft/clone' -and $Query.name -eq 'n' }
        Copy-HubSpotHubDbRow -Table t -RowId 1, 2 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/rows/draft/batch/clone' -and $Body.inputs[1].id -eq '2' -and -not $Body.inputs[1].ContainsKey('name') }
    }

    It 'Imports a file with its column mapping' {
        $Csv = Join-Path $TestDrive 'rows.CSV'
        Set-Content $Csv 'a'
        Import-HubSpotHubDbTable -Table t -Path $Csv -ColumnMapping @{ 2 = 'price' } -SkipRows 1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/t/draft/import' -and $Form.file.Name -eq 'rows.CSV' -and $Form.config.format -eq 'csv' -and $Form.config.columnMappings[0].source -eq 2 -and $Form.config.columnMappings[0].target -eq 'price' -and -not $Form.config.ContainsKey('idSourceColumn') }
    }

    It 'Exports the published or draft table to a file' {
        Mock Invoke-HubSpotWebRequest { Set-Content $OutFile 'x' }
        (Export-HubSpotHubDbTable -Table t -Path (Join-Path $TestDrive 't.xlsx') -Format XLSX -Draft).Name | Should -Be 't.xlsx'
        Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/draft/export?format=XLSX' }
    }
} }

InModuleScope PSHubSpot { Describe 'CMS source code, redirects, search and audit' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; objects = @([PSCustomObject]@{ id = 'm' }); results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Escapes each segment of a file path and uploads with PUT, or POST with -NoClobber' {
        $File = Join-Path $TestDrive 'a b.css'
        Set-Content $File 'x'
        Set-HubSpotSourceCode -Path '/my theme/a b.css' -File $File -NoClobber | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'cms/source-code/2026-09/published/content/my%20theme/a%20b.css' -and $Form.file.Name -eq 'a b.css' }
        Get-HubSpotSourceCode -Path 'my theme' -Environment draft -Metadata | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/source-code/2026-09/draft/metadata/my%20theme' }
    }

    It 'Returns $false with a warning for an invalid file' {
        Mock Invoke-HubSpotRestMethod { throw 'HubSpot: Error validating template.' }
        $File = Join-Path $TestDrive 'bad.html'
        Set-Content $File 'x'
        Test-HubSpotSourceCode -Path 'bad.html' -File $File -WarningVariable Warnings -WarningAction SilentlyContinue | Should -BeFalse
        $Warnings | Should -Match 'Error validating template'
    }

    It 'Updates only the given redirect settings' {
        Set-HubSpotUrlRedirect -RedirectId 5 -RedirectStyle 302 -Properties @{ isPattern = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.Count -eq 2 -and $Body.redirectStyle -eq 302 -and $Body.isPattern }
        (Get-HubSpotUrlMapping)[0].id | Should -Be 'm'
    }

    It 'Merges search options into the query' {
        Search-HubSpotSite -Query q -Type SITE_PAGE -Parameters @{ language = 'en' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.q -eq 'q' -and $Query.type -eq 'SITE_PAGE' -and $Query.language -eq 'en' -and $Query.limit -eq 10 }
    }

    It 'Sends the audit log''s -Before as epoch milliseconds' {
        Get-HubSpotContentAuditLog -Before ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.before -eq 1767225600000 -and $Paginate }
    }

    It 'Exports the audit log with the account''s ID' {
        Mock Get-HubSpotAccount { [PSCustomObject]@{ portalId = 42 } }
        Export-HubSpotContentAuditLog -Email a@example.com -RecipientUserId 7 -ObjectType EMAIL -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.portalId -eq 42 -and $Body.recipientUserIds -eq 7 -and $Body.type -eq '' -and $Body.filters.objectType -eq 'EMAIL' }
    }
} }

InModuleScope PSHubSpot { Describe 'CMS content' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Lists content with filters, reads several in a batch and drafts one at a time' {
        Get-HubSpotContent -Type BlogPost -Filter @{ state = 'PUBLISHED' } -Property name | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/posts' -and $Paginate -and $Query.state -eq 'PUBLISHED' -and $Query.property -eq 'name' }
        [PSCustomObject]@{ id = 1 }, [PSCustomObject]@{ id = 2 } | Get-HubSpotContent -Type SitePage | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'cms/pages/2026-09/site-pages/batch/read' -and $Body.inputs.Count -eq 2 }
        Get-HubSpotContent -Type LandingPage -Id 1, 2 -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'cms/pages/2026-09/landing-pages/2/draft' }
    }

    It 'Creates one item, or several in a batch' {
        New-HubSpotContent -Type BlogTag -Properties @{ name = 'a' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/tags' -and $Body.name -eq 'a' }
        @{ name = 'a' }, @{ name = 'b' } | New-HubSpotContent -Type BlogTag | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/tags/batch/create' -and $Body.inputs.Count -eq 2 }
    }

    It 'Updates the draft without sending the ID in the body, or several in a batch' {
        $Properties = @{ htmlTitle = 't' }
        Set-HubSpotContent -Type SitePage -Id 5 -Properties $Properties -Draft | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'cms/pages/2026-09/site-pages/5/draft' -and -not $Body.ContainsKey('id') }
        $Properties.ContainsKey('id') | Should -BeFalse
        @{ id = 1 }, @{ id = 2 } | Set-HubSpotContent -Type BlogAuthor | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/authors/batch/update' }
    }

    It 'Deletes several items in a batch' {
        Remove-HubSpotContent -Type LandingPageFolder -Id 1, 2 -Confirm:$false | Should -BeNullOrEmpty
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/pages/2026-09/landing-pages/folders/batch/archive' -and $Body.inputs.Count -eq 2 }
    }

    It 'Publishes now or schedules' {
        Publish-HubSpotContent -Type BlogPost -Id 5
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/posts/5/draft/push-live' }
        Publish-HubSpotContent -Type BlogPost -Id 5 -PublishDate ([datetime]::new(2027, 1, 1, 0, 0, 0, [DateTimeKind]::Utc))
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blogs/2026-09/posts/schedule' -and $Body.publishDate -eq '2027-01-01T00:00:00.0000000Z' }
    }

    It 'Restores a revision live or into the draft, and pages revisions 25 at a time' {
        Restore-HubSpotContentRevision -Type SitePage -Id 5 -RevisionId 7 -ToDraft -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/pages/2026-09/site-pages/5/revisions/7/restore-to-draft' }
        Get-HubSpotContentRevision -Type Blog -Id 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/blog-settings/2026-09/settings/5/revisions' -and $Query.limit -eq 25 }
    }

    It 'Manages translations and language groups' {
        New-HubSpotContentTranslation -Type BlogTag -Id 5 -Language de -Properties @{ name = 'n' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/tags/multi-language/create-language-variation' -and $Body.name -eq 'n' -and $Body.language -eq 'de' -and -not $Body.ContainsKey('primaryLanguage') }
        Set-HubSpotContentLanguage -Type SitePage -Id 5 -MakePrimary
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -like '*/multi-language/set-new-lang-primary' -and $Body.id -eq 5 }
        Set-HubSpotContentLanguage -Type SitePage -PrimaryId 5 -Languages @{ '5' = 'en' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/multi-language/update-languages' -and $Body.languages['5'] -eq 'en' }
    }

    It 'Runs page A/B tests' {
        New-HubSpotPageVariation -Type LandingPage -PageId 5 -Name B | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/pages/2026-09/landing-pages/ab-test/create-variation' -and $Body.contentId -eq 5 -and $Body.variationName -eq 'B' }
        Stop-HubSpotPageAbTest -Type LandingPage -AbTestId 9 -WinnerId 5
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/ab-test/end' -and $Body.winnerId -eq 5 }
    }
} }
InModuleScope PSHubSpot { Describe 'Media bridge' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }); visibilitySettings = @() } }
    }

    It 'Uses the app''s media bridge paths and the developer API key for properties and schemas' {
        Get-HubSpotProperty -AppId 7 -ObjectType a7_Videos | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/7/properties/a7_Videos' -and $UseDeveloperApiKey }
        Remove-HubSpotPropertyGroup -AppId 7 -ObjectType a7_Videos -Name g -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/7/properties/a7_Videos/groups/g' -and $UseDeveloperApiKey }
        Get-HubSpotProperty -ObjectType contacts | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/properties/2026-09/contacts' -and -not $UseDeveloperApiKey }
        Get-HubSpotSchema -AppId 7 -ObjectType a, b | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Uri -like 'media-bridge/2026-09/7/schemas/?' -and $UseDeveloperApiKey }
        Set-HubSpotSchema -AppId 7 -ObjectType a -SingularLabel Clip | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/7/schemas/a' -and $Body.labels.singular -eq 'Clip' }
    }

    It 'Changes only the given event visibility settings' {
        Set-HubSpotMediaBridgeEventVisibility -AppId 7 -EventType ALL -ShowInTimeline $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.showInTimeline -eq $false -and -not $Body.ContainsKey('showInReporting') -and $Body.updatedAt -gt 0 }
        Set-HubSpotMediaBridge -AppId 7 -Name n -Register | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Uri -eq 'media-bridge/2026-09/7/settings/register' -and $Body.name -eq 'n' -and $UseDeveloperApiKey }
    }

    It 'Manages oEmbed domains, deleting by query' {
        New-HubSpotMediaBridgeOEmbedDomain -AppId 7 -Scheme 'https://x/*' -Url 'https://x/oembed' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.endpoints.schemes[0] -eq 'https://x/*' -and $Body.endpoints.discovery -eq $false -and -not $Body.ContainsKey('portalId') }
        [PSCustomObject]@{ id = 5 } | Remove-HubSpotMediaBridgeOEmbedDomain -AppId 7 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'media-bridge/2026-09/7/settings/oembed-domains' -and $Query.id -eq 5 }
    }

    It 'Sends each kind of media event' {
        Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId s -PlayedPercent 50 -OccurredAt ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -Properties @{ mediaBridgeId = 3 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/events/media-played-percent' -and $Body.playedPercent -eq 50 -and $Body.occurredTimestamp -eq 1767225600000 -and $Body.mediaBridgeId -eq 3 -and -not $UseDeveloperApiKey }
        Send-HubSpotMediaBridgeEvent -MediaType AUDIO -SessionId s -RawData @{ a = 1 } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'media-bridge/2026-09/events/attention-span' -and $Body.rawDataMap.a -eq 1 }
    }

    It 'Adds content to a language group and clones content' {
        Add-HubSpotContentTranslation SitePage 2 -PrimaryId 1 -Language fr | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/multi-language/attach-to-lang-group' -and $Body.primaryId -eq 1 -and $Body.language -eq 'fr' -and -not $Body.ContainsKey('primaryLanguage') }
        Add-HubSpotContentTranslation BlogPost 2 -PrimaryId 1 -Language fr -PrimaryLanguage en | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.primaryLanguage -eq 'en' }
        Copy-HubSpotContent LandingPage 3 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/clone' -and $Body.id -eq 3 -and -not $Body.ContainsKey('cloneName') }
        Copy-HubSpotContent LandingPage 3 -Name c | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.cloneName -eq 'c' }
    }

    It 'Clones and updates HubDB table drafts' {
        Copy-HubSpotHubDbTable t -NewName n -CopyRows | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/draft/clone' -and $Body.copyRows -eq $true -and $Body.isHubspotDefined -eq $false -and -not $Body.ContainsKey('newLabel') }
        Set-HubSpotHubDbTable t -Label L -Properties @{ label = 'x'; useForPages = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/hubdb/2026-09/tables/t/draft' -and $Method -eq 'Patch' -and $Body.label -eq 'L' -and $Body.useForPages -and -not $Body.ContainsKey('columns') }
    }

    It 'Extracts a source code archive and waits for the task' {
        Mock Start-Sleep {}
        Mock Get-HubSpotSourceCodeExtraction { [PSCustomObject]@{ status = 'COMPLETE' } }
        (Expand-HubSpotSourceCodeArchive 'a/b.zip').id | Should -Be '1'
        Should -Invoke Get-HubSpotSourceCodeExtraction -Times 0 -Exactly
        (Expand-HubSpotSourceCodeArchive '/a/b.zip' -Wait).status | Should -Be 'COMPLETE'
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Body.path -eq '/a/b.zip' }
        Should -Invoke Get-HubSpotSourceCodeExtraction -ParameterFilter { $TaskId -eq '1' }
    }

    It 'Stops waiting when the status call fails, rather than polling forever' {
        Mock Start-Sleep {}
        Mock Get-HubSpotSourceCodeExtraction { Write-Error 'status call failed' }
        Expand-HubSpotSourceCodeArchive '/a/b.zip' -Wait -ErrorAction SilentlyContinue | Should -BeNullOrEmpty
        Should -Invoke Get-HubSpotSourceCodeExtraction -Times 1 -Exactly
    }

    It 'Reads domains and URL redirects by ID or as a list' {
        Get-HubSpotDomain 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/domains/2026-09/5' -and -not $Paginate }
        Get-HubSpotDomain -Archived | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/domains/2026-09' -and $Query.archived -and $Paginate }
        Get-HubSpotUrlRedirect 6 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/url-redirects/2026-09/6' }
        Get-HubSpotUrlRedirect -Limit 3 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'cms/url-redirects/2026-09' -and $Limit -eq 3 -and $Paginate }
    }

    It 'Creates a URL mapping with extra settings' {
        New-HubSpotUrlMapping /old /new -Properties @{ isPattern = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'url-mappings/2026-09/url-mappings' -and $Body.routePrefix -eq '/old' -and $Body.redirectStyle -eq 301 -and $Body.isPattern }
    }
} }
