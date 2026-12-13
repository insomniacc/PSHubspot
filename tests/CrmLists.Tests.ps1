#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'CrmLists' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ list = [PSCustomObject]@{ listId = '1' }; lists = @([PSCustomObject]@{ listId = '2' }); folder = [PSCustomObject]@{ id = '3' }; updatedList = [PSCustomObject]@{ listId = '4' } } }
    }

    It 'Pages list searches by offset until hasMore is false, stopping at -Limit' {
        $Script:Pages = 0
        Mock Invoke-HubSpotRestMethod {
            $Script:Pages++
            [PSCustomObject]@{ lists = @(1..2 | ForEach-Object { [PSCustomObject]@{ listId = "$Script:Pages-$_" } }); offset = $Body.offset + 2; hasMore = $Script:Pages -lt 3 }
        }
        @(Get-HubSpotList -Query q -ObjectTypeId 0-1).Count | Should -Be 6
        Should -Invoke Invoke-HubSpotRestMethod -Times 3 -Exactly -ParameterFilter { $Uri -eq 'crm/lists/2026-09/search' -and $Body.objectTypeId -eq '0-1' -and $Body.processingTypes -is [array] }
        $Script:Pages = 0
        @(Get-HubSpotList -Limit 3).Count | Should -Be 3
    }

    It 'Gets lists by ID or name' {
        (Get-HubSpotList -ListId 2, 5 -IncludeFilters).listId | Should -Be '2'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09' -and $Query.listIds.Count -eq 2 -and $Query.includeFilters }
        (Get-HubSpotList -Name 'A list' -ObjectTypeId 0-1).listId | Should -Be '1'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/object-type-id/0-1/name/A%20list' }
    }

    It 'Creates a list with settings and a folder' {
        (New-HubSpotList -Name n -ObjectTypeId 0-1 -ProcessingType MANUAL -FolderId 3 -Settings @{ membershipSettings = @{ includeUnassigned = $true } }).listId | Should -Be '1'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.listFolderId -eq '3' -and $Body.membershipSettings.includeUnassigned -and -not $Body.ContainsKey('filterBranch') }
    }

    It 'Makes one call per list setting' {
        (Set-HubSpotList -ListId 4 -Name n -FolderId 3).listId | Should -Be '4'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/4/update-list-name' -and $Query.listName -eq 'n' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/folders/move-list' -and $Body.newFolderId -eq '3' }
        Should -Invoke Invoke-HubSpotRestMethod -Times 0 -Exactly -ParameterFilter { $Uri -like '*update-list-filters' }
    }

    It 'Adds piped records in one call, as a JSON array' {
        [PSCustomObject]@{ id = '7' }, [PSCustomObject]@{ id = '8' } | Add-HubSpotListMember -ListId 4 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Method -eq 'Put' -and $Uri -eq 'crm/lists/2026-09/4/memberships/add' -and $Body -eq '["7","8"]' }
        Add-HubSpotListMember -ListId 4 -RecordId 9 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body -eq '["9"]' }
        Add-HubSpotListMember -ListId 4 -RecordId 9 -RemoveRecordId 10 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/memberships/add-and-remove' -and $Body.recordIdsToAdd[0] -eq '9' -and $Body.recordIdsToRemove[0] -eq '10' }
    }

    It 'Removes members, or all of them' {
        Remove-HubSpotListMember -ListId 4 -RecordId 7 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/4/memberships/remove' -and $Body -eq '["7"]' }
        Remove-HubSpotListMember -ListId 4 -All -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'crm/lists/2026-09/4/memberships' }
    }

    It 'Adds an id to members for piping' {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ recordId = 51; membershipTimestamp = 't' } }
        (Get-HubSpotListMember -ListId 4 -JoinOrder).id | Should -Be '51'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/4/memberships/join-order' -and $Paginate }
    }

    It 'Reads memberships of piped records in one batch' {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @(1, 2) } }
        [PSCustomObject]@{ id = '7' }, [PSCustomObject]@{ id = '8' } | Get-HubSpotListMembership -ObjectTypeId 0-1 | Should -Be 1, 2
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Body.inputs.Count -eq 2 -and $Body.inputs[1].recordId -eq '8' -and $Body.inputs[0].objectTypeId -eq '0-1' }
    }

    It 'Renames and moves folders' {
        (Set-HubSpotListFolder -FolderId 3 -Name f -ParentFolderId 0).id | Should -Be '3'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/folders/3/rename' -and $Query.newFolderName -eq 'f' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/folders/3/move/0' }
    }

    It 'Schedules a conversion by date or inactivity' {
        Set-HubSpotListConversion -ListId 4 -Date ([datetime]'2027-02-03') | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.conversionType -eq 'CONVERSION_DATE' -and $Body.year -eq 2027 -and $Body.month -eq 2 -and $Body.day -eq 3 }
        Set-HubSpotListConversion -ListId 4 -Inactivity 2 -TimeUnit WEEK | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.conversionType -eq 'INACTIVITY' -and $Body.offset -eq 2 -and $Body.timeUnit -eq 'WEEK' }
    }

    It 'Creates a list folder and returns the folder' {
        (New-HubSpotListFolder -Name f).id | Should -Be '3'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'crm/lists/2026-09/folders' -and -not $Body.ContainsKey('parentFolderId') }
        New-HubSpotListFolder -Name f -ParentFolderId 2 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.parentFolderId -eq 2 }
    }
}}
