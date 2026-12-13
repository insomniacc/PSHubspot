#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Core' {
    BeforeAll {
        function New-TestSecret([string]$Value){ ConvertTo-SecureString $Value -AsPlainText -Force }

        #? Builds the error Invoke-RestMethod throws for an HTTP failure, on PS 5.1 and 7
        function New-HttpError([int]$StatusCode, [string]$Body, [hashtable]$Headers = @{}){
            $Response = [PSCustomObject]@{ StatusCode = $StatusCode; TestHeaders = $Headers }
            $Response | Add-Member ScriptMethod GetValues { param($Name) $this.TestHeaders[$Name] } -PassThru | Out-Null
            $Response | Add-Member NoteProperty Headers $Response -Force
            $Exception = [System.Exception]::new("Response status code does not indicate success: $StatusCode")
            $Exception | Add-Member NoteProperty Response $Response
            $ErrorRecord = [System.Management.Automation.ErrorRecord]::new($Exception, 'WebCmdletWebResponseException', 'InvalidOperation', $null)
            if($Body){ $ErrorRecord.ErrorDetails = [System.Management.Automation.ErrorDetails]::new($Body) }
            $ErrorRecord
        }
    }

    BeforeEach {
        $Script:HubSpotAuth = @{ Type = 'AccessToken'; BaseUrl = 'https://api.hubapi.com'; AccessToken = (New-TestSecret 'token123'); DeveloperApiKey = (New-TestSecret 'devkey'); MaxRetries = 2; WebParameters = @{} }
    }

    Describe 'Set-HubSpotAuth' {
        It 'Sets access token authentication' {
            Set-HubSpotAuth -AccessToken (New-TestSecret 'abc')
            $Script:HubSpotAuth.Type | Should -Be 'AccessToken'
            [System.Net.NetworkCredential]::new('', $Script:HubSpotAuth.AccessToken).Password | Should -Be 'abc'
        }

        It 'Requests an OAuth token with the refresh token grant' {
            Mock Invoke-RestMethod { [PSCustomObject]@{ access_token = 'oauth-token'; expires_in = 1800; refresh_token = 'rotated' } }
            Set-HubSpotAuth -ClientId 'id' -ClientSecret (New-TestSecret 'secret') -RefreshToken (New-TestSecret 'refresh')
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly -ParameterFilter {
                $Uri -eq 'https://api.hubapi.com/oauth/2026-09/token' -and $Body.grant_type -eq 'refresh_token' -and $Body.refresh_token -eq 'refresh' -and $Body.client_secret -eq 'secret'
            }
            [System.Net.NetworkCredential]::new('', $Script:HubSpotAuth.AccessToken).Password | Should -Be 'oauth-token'
            [System.Net.NetworkCredential]::new('', $Script:HubSpotAuth.RefreshToken).Password | Should -Be 'rotated'
        }

        It 'Uses the client credentials grant without a refresh token' {
            Mock Invoke-RestMethod { [PSCustomObject]@{ access_token = 'cc-token'; expires_in = 1800 } }
            Set-HubSpotAuth -ClientId 'id' -ClientSecret (New-TestSecret 'secret') -Scope 'crm.objects.contacts.read', 'oauth'
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly -ParameterFilter { $Body.grant_type -eq 'client_credentials' -and $Body.scope -eq 'crm.objects.contacts.read oauth' }
        }

        It 'Keeps the previous authentication when the OAuth token request fails' {
            Mock Invoke-RestMethod { throw (New-HttpError 400 '{"message":"bad client"}') }
            { Set-HubSpotAuth -ClientId 'id' -ClientSecret (New-TestSecret 'wrong') } | Should -Throw '*bad client*'
            $Script:HubSpotAuth.Type | Should -Be 'AccessToken'
        }

        It 'Restores an object from Get-HubSpotAuth' {
            $Saved = Get-HubSpotAuth
            $Script:HubSpotAuth = $null
            $Saved | Set-HubSpotAuth
            $Script:HubSpotAuth.Type | Should -Be 'AccessToken'
        }
    }

    Describe 'Assert-HubSpotAuth' {
        It 'Throws when no authentication is set' {
            $Script:HubSpotAuth = $null
            { Assert-HubSpotAuth } | Should -Throw '*Set-HubSpotAuth*'
        }

        It 'Throws when a developer API key is needed but not set' {
            $Script:HubSpotAuth.DeveloperApiKey = $null
            { Assert-HubSpotAuth -UseDeveloperApiKey } | Should -Throw '*developer API key*'
        }

        It 'Renews an OAuth token that is about to expire, and not one that is valid' {
            Mock Invoke-RestMethod { [PSCustomObject]@{ access_token = 'new'; expires_in = 1800 } }
            $Script:HubSpotAuth = @{ Type = 'OAuth'; BaseUrl = 'https://api.hubapi.com'; ClientId = 'id'; ClientSecret = (New-TestSecret 's'); RefreshToken = (New-TestSecret 'r'); Expires = (Get-Date).AddSeconds(30); WebParameters = @{} }
            Assert-HubSpotAuth
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly
            Assert-HubSpotAuth
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly
        }
    }

    Describe 'Invoke-HubSpotWebRequest' {
        BeforeEach {
            Mock Start-Sleep {}
        }

        It 'Adds the bearer token and resolves relative URIs' {
            Mock Invoke-RestMethod { 'ok' }
            Invoke-HubSpotWebRequest -Uri '/crm/objects/2026-09/contacts' -UseRestMethod | Should -Be 'ok'
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://api.hubapi.com/crm/objects/2026-09/contacts' -and $Headers.Authorization -eq 'Bearer token123' }
        }

        It 'Sends the developer API key as hapikey and keeps it out of verbose output and errors' {
            Mock Invoke-RestMethod { throw (New-HttpError 404 '{"message":"not found"}') }
            $Verbose = Invoke-HubSpotWebRequest -Uri 'app-webhooks/2026-09/1/settings?a=1' -UseRestMethod -UseDeveloperApiKey -Verbose -ErrorVariable Failure -ErrorAction SilentlyContinue 4>&1
            Should -Invoke Invoke-RestMethod -ParameterFilter { $Uri -like '*settings?a=1&hapikey=devkey' -and -not $Headers.Authorization }
            "$Verbose" | Should -Not -BeLike '*devkey*'
            "$($Failure[-1])" | Should -Not -BeLike '*devkey*'
        }

        It 'Waits for the rate limit window and retries a 429' {
            $Script:Calls = 0
            Mock Invoke-RestMethod {
                $Script:Calls++
                if($Script:Calls -eq 1){ throw (New-HttpError 429 '{"message":"limit","policyName":"TEN_SECONDLY_ROLLING"}' @{ 'X-HubSpot-RateLimit-Interval-Milliseconds' = '10000' }) }
                'ok'
            }
            Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -WarningAction SilentlyContinue -ErrorVariable Errors | Should -Be 'ok'
            Should -Invoke Start-Sleep -Times 1 -Exactly -ParameterFilter { $Seconds -eq 10 }
            $Errors.Count | Should -Be 0
        }

        It 'Gives the caller only its own error' {
            Mock Invoke-RestMethod { throw (New-HttpError 400 '{"message":"bad"}') }
            Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorVariable Errors -ErrorAction SilentlyContinue | Out-Null
            $Errors.Count | Should -Be 1
            "$($Errors[0])" | Should -BeLike 'HubSpot: bad `[GET*'
        }

        It 'Does not retry the daily rate limit' {
            Mock Invoke-RestMethod { throw (New-HttpError 429 '{"message":"daily","policyName":"DAILY"}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw '*daily*'
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly
        }

        It 'Retries transient failures up to MaxRetries, then writes HubSpot''s message' {
            Mock Invoke-RestMethod { throw (New-HttpError 503 '{"message":"unavailable","category":"SERVICE","correlationId":"c-1"}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -WarningAction SilentlyContinue -ErrorAction Stop } | Should -Throw 'HubSpot: unavailable (SERVICE) CorrelationId: c-1 `[GET https://api.hubapi.com/x`]'
            Should -Invoke Invoke-RestMethod -Times 3 -Exactly
        }

        It 'Does not retry a POST after a gateway timeout, it may already have been processed' {
            Mock Invoke-RestMethod { throw (New-HttpError 504 '') }
            Invoke-HubSpotWebRequest -Uri 'x' -Method Post -UseRestMethod -ErrorAction SilentlyContinue
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly
            Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction SilentlyContinue -WarningAction SilentlyContinue
            Should -Invoke Invoke-RestMethod -Times 4 -Exactly
        }

        It 'Does not retry client errors' {
            Mock Invoke-RestMethod { throw (New-HttpError 400 '{"message":"bad"}') }
            Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction SilentlyContinue
            Should -Invoke Invoke-RestMethod -Times 1 -Exactly
        }

        It 'Adds the messages of HubSpot''s error details, once each' {
            Mock Invoke-RestMethod { throw (New-HttpError 400 '{"message":"Validation failed.","errors":[{"message":"a is missing."},{"message":"Validation failed."},{"message":"b is missing."}]}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw 'HubSpot: Validation failed. a is missing. b is missing. `[GET*'
        }

        It 'Names error details that have no message by their type' {
            Mock Invoke-RestMethod { throw (New-HttpError 400 '{"message":"There were errors validating your email.","errors":[{"errorType":"CAN_SPAM_NOT_CONFIGURED"},{"errorType":"REPLY_TO_FAILED_VALIDATION"}]}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw 'HubSpot: There were errors validating your email. CAN_SPAM_NOT_CONFIGURED REPLY_TO_FAILED_VALIDATION `[GET*'
        }

        It 'Names the scopes a call is missing' {
            Mock Invoke-RestMethod { throw (New-HttpError 403 '{"message":"This app hasn''t been granted all required scopes.","errors":[{"message":"All of the following scopes are required.","context":{"requiredGranularScopes":["a.read","b.write","a.read"]}}],"category":"MISSING_SCOPES"}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw 'HubSpot: This app hasn''t been granted all required scopes. All of the following scopes are required. a.read, b.write (MISSING_SCOPES)*'
        }

        It 'Masks a developer API key quoted in an error' {
            Mock Invoke-RestMethod { throw (New-HttpError 403 '{"message":"This hapikey (na1-0000-1111-2222-333333333333) does not have proper permissions!"}') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw 'HubSpot: This hapikey (***) does not have proper permissions! `[GET*'
        }

        It 'Falls back to the HTTP message for non JSON errors' {
            Mock Invoke-RestMethod { throw (New-HttpError 404 '<html>Not Found</html>') }
            { Invoke-HubSpotWebRequest -Uri 'x' -UseRestMethod -ErrorAction Stop } | Should -Throw '*404*'
        }
    }

    Describe 'Invoke-HubSpotRestMethod' {
        It 'Builds the query string: repeated arrays, lower case booleans, no empty values' {
            Mock Invoke-HubSpotWebRequest { 'ok' }
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Query ([ordered]@{ properties = 'a', 'b'; archived = $true; empty = $null; name = 'a b' }) | Should -Be 'ok'
            Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Uri -eq 'crm/x?properties=a&properties=b&archived=true&name=a%20b' }
        }

        It 'Sends the body as UTF-8 JSON' {
            Mock Invoke-HubSpotWebRequest {}
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Method Post -Body @{ properties = @{ firstname = 'Maria' } }
            Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Body -eq '{"properties":{"firstname":"Maria"}}' -and $ContentType -eq 'application/json; charset=utf-8' -and $Method -eq 'Post' }
            Invoke-HubSpotRestMethod -Uri 'x' -Method Put -Body 'source' -ContentType 'text/plain'
            Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Body -eq 'source' -and $ContentType -eq 'text/plain' }
        }

        It 'Sends an empty JSON body with a POST that has none' {
            Mock Invoke-HubSpotWebRequest {}
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Method Post
            Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter { $Body -eq '{}' -and $ContentType -like 'application/json*' }
        }

        It 'Sends -Form as multipart/form-data with files and JSON fields' {
            Mock Invoke-HubSpotWebRequest {}
            $File = Join-Path $TestDrive 'a.csv'
            [System.IO.File]::WriteAllText($File, "Email`nzo$([char]0xEB)@example.com")
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Method Post -Form ([ordered]@{ request = @{ name = 'n' }; files = Get-Item $File })
            Should -Invoke Invoke-HubSpotWebRequest -ParameterFilter {
                $Boundary = $ContentType -replace '^multipart/form-data; boundary='
                $Text = [System.Text.Encoding]::UTF8.GetString($Body)
                $Text -eq "--$Boundary`r`nContent-Disposition: form-data; name=`"request`"`r`n`r`n{`"name`":`"n`"}`r`n--$Boundary`r`nContent-Disposition: form-data; name=`"files`"; filename=`"a.csv`"`r`nContent-Type: application/octet-stream`r`n`r`nEmail`nzo$([char]0xEB)@example.com`r`n--$Boundary--`r`n"
            }
        }

        It 'Returns nothing for an empty response' {
            Mock Invoke-HubSpotWebRequest { '' }
            @(Invoke-HubSpotRestMethod -Uri 'crm/x' -Method Delete).Count | Should -Be 0
        }

        It 'Follows the after cursor in the query string for GET' {
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @(1, 2); paging = @{ next = @{ after = '2' } } } } -ParameterFilter { $Uri -notlike '*after=*' }
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @(3) } } -ParameterFilter { $Uri -like '*after=2*' }
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Query @{ limit = 2 } -Paginate | Should -Be 1, 2, 3
        }

        It 'Follows the after cursor in the body for POST, without changing the caller''s body' {
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @('a'); paging = @{ next = @{ after = '1' } } } } -ParameterFilter { $Body -notlike '*"after"*' }
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @('b') } } -ParameterFilter { $Body -like '*"after":"1"*' }
            $Body = @{ limit = 1 }
            Invoke-HubSpotRestMethod -Uri 'crm/x/search' -Method Post -Body $Body -Paginate | Should -Be 'a', 'b'
            $Body.ContainsKey('after') | Should -BeFalse
        }

        It 'Refuses to paginate a POST whose body cannot hold the cursor, and paginates one without a body' {
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @('a'); paging = @{ next = @{ after = '1' } } } } -ParameterFilter { $Body -notlike '*"after"*' }
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @('b') } } -ParameterFilter { $Body -like '*"after":"1"*' }
            { Invoke-HubSpotRestMethod -Uri 'crm/x/search' -Method Post -Body '{"query":"a"}' -Paginate } | Should -Throw '*-Body as a hashtable*'
            Should -Invoke Invoke-HubSpotWebRequest -Times 0 -Exactly
            Invoke-HubSpotRestMethod -Uri 'crm/x/search' -Method Post -Paginate | Should -Be 'a', 'b'
        }

        It 'Stops when a page returns the cursor it was asked for' {
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @(1); paging = @{ next = @{ after = 'same' } } } }
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Paginate | Should -Be 1, 1
            Should -Invoke Invoke-HubSpotWebRequest -Times 2 -Exactly
        }

        It 'Stops at -Limit' {
            Mock Invoke-HubSpotWebRequest { [PSCustomObject]@{ results = @(1, 2, 3); paging = @{ next = @{ after = 'x' } } } }
            Invoke-HubSpotRestMethod -Uri 'crm/x' -Paginate -Limit 2 | Should -Be 1, 2
            Should -Invoke Invoke-HubSpotWebRequest -Times 1 -Exactly
        }

        It 'Writes an error for each failed input of a batch, except records without associations' {
            Mock Invoke-HubSpotWebRequest {
                [PSCustomObject]@{ status = 'COMPLETE'; numErrors = 2; results = @(1); errors = @(
                    [PSCustomObject]@{ message = 'dup'; category = 'CONFLICT' }
                    [PSCustomObject]@{ message = 'none'; category = 'OBJECT_NOT_FOUND'; subCategory = 'crm.associations.NO_ASSOCIATIONS_FOUND' }
                ) }
            }
            $Output = Invoke-HubSpotRestMethod -Uri 'crm/x/batch/create' -Method Post -Body @{} -ErrorVariable Failures -ErrorAction SilentlyContinue
            $Output.results | Should -Be 1
            @($Failures).Count | Should -Be 1
            "$Failures" | Should -BeLike 'HubSpot: dup (CONFLICT)*'
        }
    }
}}
