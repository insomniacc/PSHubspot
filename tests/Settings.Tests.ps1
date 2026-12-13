#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Settings' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Maps audit log filters to each log''s parameters' {
        $Day = [datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)
        Get-HubSpotAuditLog Audit -UserId 1, 2 -After $Day | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'account-info/2026-09/activity/audit-logs' -and $Query.actingUserId.Count -eq 2 -and $Query.occurredAfter -eq '2026-01-01T00:00:00.0000000Z' }
        Get-HubSpotAuditLog Security -UserId 1 -After $Day | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/security' -and $Query.userId -eq 1 -and $Query.fromTimestamp -eq 1767225600000 }
        { Get-HubSpotAuditLog Login -UserId 1, 2 } | Should -Throw '*one -UserId*'
    }

    It 'Creates a team with main and additional members' {
        New-HubSpotTeam -Name t -UserId 1 -ExtraUserId 2, 3 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.members.Count -eq 3 -and $Body.members[0].type -eq 'DEFAULT' -and $Body.members[2].type -eq 'EXTRA' -and -not $Body.ContainsKey('parentTeamId') }
    }

    It 'Adds piped team members in one batch' {
        [PSCustomObject]@{ id = '1' }, [PSCustomObject]@{ id = '2' } | Add-HubSpotTeamMember -TeamId 9 -Extra | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'settings/teams/2026-09/9/members/batch' -and $Body.inputs.Count -eq 2 -and $Body.inputs[1].type -eq 'EXTRA' }
        Remove-HubSpotTeamMember -TeamId 9 -UserId 1 -Confirm:$false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -eq 'settings/teams/2026-09/9/members/1' -and $Query.type -eq 'DEFAULT' }
    }

    It 'Finds users by email, escaping it in the path' {
        Get-HubSpotUser -UserId 'a+b@example.com' -IdProperty EMAIL | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'settings/users/2026-09/a%2Bb%40example.com' -and $Query.idProperty -eq 'EMAIL' }
    }

    It 'Keeps the half of a user''s name that isn''t given' {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; firstName = 'Jane'; lastName = 'Doe' } } -ParameterFilter { -not $Method }
        Set-HubSpotUser -UserId jane@example.com -IdProperty EMAIL -LastName Smith | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Body.firstName -eq 'Jane' -and $Body.lastName -eq 'Smith' -and $Query.idProperty -eq 'EMAIL' }
        Set-HubSpotUser -UserId 1 -FirstName Ann -LastName Lee | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { -not $Method }
    }

    It 'Sends only the given user settings' {
        Set-HubSpotUser -UserId 1 -SecondaryTeamIds @() -RoleId 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Body.roleId -eq 5 -and $Body.secondaryTeamIds.Count -eq 0 -and $Body.Count -eq 2 }
        New-HubSpotUser -Email a@b.c | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.email -eq 'a@b.c' -and $Body.sendWelcomeEmail -eq $false -and $Body.Count -eq 2 }
    }

    It 'Introspects the session''s OAuth token with a form body' {
        Mock Invoke-RestMethod { 'info' }
        Mock Get-HubSpotAuth { @{ AccessToken = (ConvertTo-SecureString 'tok' -AsPlainText -Force); ClientId = 'cid'; ClientSecret = (ConvertTo-SecureString 'sec' -AsPlainText -Force) } }
        Get-HubSpotOAuthToken | Should -Be 'info'
        Should -Invoke Invoke-RestMethod -ParameterFilter { $Uri -eq 'https://api.hubapi.com/oauth/2026-09/token/introspect' -and $Body.token -eq 'tok' -and $Body.client_id -eq 'cid' -and $Body.client_secret -eq 'sec' -and $ContentType -eq 'application/x-www-form-urlencoded' }
        { Revoke-HubSpotOAuthToken -Confirm:$false } | Should -Throw '*-RefreshToken*'
    }

    It 'Checks and revokes OAuth tokens given as parameters without a session' {
        Mock Invoke-RestMethod { 'done' }
        $Script:HubSpotAuth = $null
        $Secret = ConvertTo-SecureString 'x' -AsPlainText -Force
        Get-HubSpotOAuthToken -Token $Secret -ClientId 'cid' -ClientSecret $Secret | Should -Be 'done'
        Revoke-HubSpotOAuthToken -RefreshToken $Secret -ClientId 'cid' -ClientSecret $Secret -Confirm:$false | Should -Be 'done'
        Should -Invoke Invoke-RestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://api.hubapi.com/oauth/2026-09/token/revoke' -and $Body.token_type_hint -eq 'refresh_token' }
    }

    It 'Returns currency lists unwrapped and single settings as they are' {
        (Get-HubSpotCurrency)[0].id | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'settings/currencies/2026-09/codes' }
        (Get-HubSpotCurrency Company).id | Should -Be '1'
    }

    It 'Adds one exchange rate directly and several in one batch' {
        New-HubSpotExchangeRate eur 0.86 -EffectiveAt ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'settings/currencies/2026-09/exchange-rates' -and $Body.fromCurrencyCode -eq 'EUR' -and $Body.effectiveAt -eq '2026-01-01T00:00:00.0000000Z' }
        @{ fromCurrencyCode = 'EUR'; conversionRate = 1 }, @{ fromCurrencyCode = 'USD'; conversionRate = 1 } | New-HubSpotExchangeRate | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/create' -and $Body.inputs.Count -eq 2 }
    }

    It 'Updates one exchange rate by ID and piped rates in one batch' {
        Set-HubSpotExchangeRate 5 0.9 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -eq 'settings/currencies/2026-09/exchange-rates/5' -and -not $Body.ContainsKey('id') -and $Body.conversionRate -eq 0.9 }
        @{ id = '5'; conversionRate = 1 }, @{ id = '6'; conversionRate = 1 } | Set-HubSpotExchangeRate | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/update' -and $Body.inputs.Count -eq 2 }
    }

    It 'Reads exchange rates by ID, singly or in one batch, and filters by pair' {
        [PSCustomObject]@{ id = '5' }, [PSCustomObject]@{ id = '6' } | Get-HubSpotExchangeRate | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/batch/read' -and $Body.inputs[1].id -eq '6' }
        Get-HubSpotExchangeRate -FromCurrencyCode EUR -ToCurrencyCode GBP | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Paginate -and $Query.fromCurrencyCode -eq 'EUR' -and $Query.toCurrencyCode -eq 'GBP' }
        { Get-HubSpotExchangeRate -FromCurrencyCode EUR } | Should -Throw
    }

    It 'Filters active tax rates' {
        Get-HubSpotTaxRate -Active | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'tax-rates/2026-09/tax-rates' -and $Query.active -eq 'true' -and $Paginate }
    }

    It 'Splits the simple IP ranges into CIDRs' {
        Mock Invoke-HubSpotRestMethod { "1.2.3.0/24`n5.6.7.0/25`n" } -ParameterFilter { $Uri -like '*/simple' }
        Get-HubSpotIpRange -Simple -Service API, EMAIL | Should -Be '1.2.3.0/24', '5.6.7.0/25'
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.service.Count -eq 2 }
    }

    It 'Reads teams with their user IDs from the users API' {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ results = @([PSCustomObject]@{ id = '1' }, [PSCustomObject]@{ id = '2' }) } } -ParameterFilter { $Uri -eq 'settings/users/2026-09/teams' }
        (Get-HubSpotTeam -TeamId 2 -IncludeUserIds).id | Should -Be '2'
        @(Get-HubSpotTeam -IncludeUserIds).Count | Should -Be 2
    }

    It 'Sets exchange rate visibility with upper-case codes' {
        [PSCustomObject]@{ fromCurrencyCode = 'eur'; toCurrencyCode = 'gbp' } | Set-HubSpotExchangeRateVisibility -Visible $false
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/update-visibility' -and $Body.fromCurrencyCode -ceq 'EUR' -and $Body.toCurrencyCode -ceq 'GBP' -and $Body.visibleInUI -eq $false }
    }

    It 'Updates only the given team settings' {
        Set-HubSpotTeam -TeamId 1 -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'settings/teams/2026-09/1' -and $Method -eq 'Patch' -and $Body.name -eq 'n' -and -not $Body.ContainsKey('parentTeamId') }
    }
}}
