#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Conversations' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @([PSCustomObject]@{ id = 'r' }) } }
    }

    It 'Lists threads with filters' {
        Get-HubSpotConversationThread -InboxId 1, 2 -Status OPEN -LatestMessageAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -Association TICKET | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/conversations/2026-09/threads' -and $Paginate -and $Query.inboxId.Count -eq 2 -and $Query.threadStatus -eq 'OPEN' -and $Query.latestMessageTimestampAfter -eq '2026-01-01T00:00:00.0000000Z' -and $Query.association -eq 'TICKET' }
    }

    It 'Updates the status and assignee of a thread, then returns it' {
        Set-HubSpotConversationThread -Id 5 -Status CLOSED -AssigneeId A-1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.status -eq 'CLOSED' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Put' -and $Uri -like '*/threads/5/assignee' -and $Body.actorId -eq 'A-1' }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/conversations/2026-09/threads/5' -and -not $Method }
        Set-HubSpotConversationThread -Id 5 -Restore -Unassign | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Query.archived -and $Body.archived -eq $false }
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Delete' -and $Uri -like '*/assignee' }
    }

    It 'Sends a comment, or a message with its channel and recipients' {
        Send-HubSpotConversationMessage -ThreadId 5 -Text t -Comment | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.type -eq 'COMMENT' -and -not $Body.ContainsKey('channelId') -and $Body.attachments.Count -eq 0 }
        Send-HubSpotConversationMessage -ThreadId 5 -Text t -ChannelId 1000 -ChannelAccountId 2 -SenderActorId A-1 -Recipients @{ deliveryIdentifier = @{ type = 'HS_EMAIL_ADDRESS'; value = 'a@b' } } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.type -eq 'MESSAGE' -and $Body.recipients.Count -eq 1 -and $Body.senderActorId -eq 'A-1' }
    }

    It 'Reads one actor directly, or several in a batch' {
        Get-HubSpotConversationActor -Id A-1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/conversations/2026-09/actors/A-1' }
        'A-1', 'E-a@b' | Get-HubSpotConversationActor | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/actors/batch/read' -and $Body.inputs.Count -eq 2 }
    }

    It 'Manages custom channels with the developer API key and the app ID' {
        New-HubSpotCustomChannel -AppId 7 -Name n -Capabilities @{ deliveryIdentifierTypes = @('HS_PHONE_NUMBER') } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $UseDeveloperApiKey -and $Query.appId -eq 7 -and $Body.capabilities.deliveryIdentifierTypes[0] -eq 'HS_PHONE_NUMBER' -and -not $Body.ContainsKey('webhookUrl') }
        Set-HubSpotCustomChannel -AppId 7 -Id 3 -Description d | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Uri -like '*/custom-channels/2026-09/3' -and $Body.channelDescription -eq 'd' -and $Body.Count -eq 1 }
    }

    It 'Publishes a custom channel message with a timestamp' {
        Send-HubSpotCustomChannelMessage -ChannelId 3 -ChannelAccountId 4 -Direction INCOMING -Text t -Senders @{ deliveryIdentifier = @{} } -Recipients @{ deliveryIdentifier = @{} } -Timestamp ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) -Properties @{ integrationIdempotencyId = 'x' } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -like '*/3/messages' -and $Body.messageDirection -eq 'INCOMING' -and $Body.timestamp -eq '2026-01-01T00:00:00.0000000Z' -and $Body.integrationIdempotencyId -eq 'x' -and -not $UseDeveloperApiKey }
    }

    It 'Creates a visitor token with an empty agent context by default' {
        New-HubSpotVisitorToken -Email a@b | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.email -eq 'a@b' -and $Body.hsCustomerAgentContext -is [hashtable] }
    }

    It 'Reads thread messages, their original content, or the list' {
        Get-HubSpotConversationMessage 1 2 -OriginalContent | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/conversations/2026-09/threads/1/messages/2/original-content' }
        [PSCustomObject]@{ threadId = '1' } | Get-HubSpotConversationMessage -Sort createdAt -Archived | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/conversations/2026-09/threads/1/messages' -and $Query.sort -eq 'createdAt' -and $Query.archived -and $Paginate }
    }

    It 'Archives conversation threads' {
        Remove-HubSpotConversationThread 1, 2 -Confirm:$false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Method -eq 'Delete' -and $Uri -like 'conversations/conversations/2026-09/threads/*' }
    }

    It 'Reads, connects and updates custom channel accounts' {
        Get-HubSpotCustomChannelAccount c a | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/custom-channels/2026-09/c/channel-accounts/a' -and -not $Paginate }
        Get-HubSpotCustomChannelAccount c -DeliveryIdentifierType HS_PHONE_NUMBER -DeliveryIdentifierValue 123 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Query.deliveryIdentifierType -eq 'HS_PHONE_NUMBER' -and $Query.deliveryIdentifierValue -eq 123 -and $Paginate }
        New-HubSpotCustomChannelAccount c -InboxId 1 -Name n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Post' -and $Body.authorized -eq $true -and -not $Body.ContainsKey('deliveryIdentifier') }
        Set-HubSpotCustomChannelAccount c a -Authorized $false | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.authorized -eq $false -and -not $Body.ContainsKey('name') }
    }

    It 'Updates custom channel message status and staging tokens' {
        Set-HubSpotCustomChannelMessage c m -Status FAILED -ErrorMessage oops | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/custom-channels/2026-09/c/messages/m' -and $Body.statusType -eq 'FAILED' -and $Body.errorMessage -eq 'oops' }
        Set-HubSpotCustomChannelStagingToken c t -AccountName n | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'conversations/custom-channels/2026-09/c/channel-account-staging-tokens/t' -and $Body.accountName -eq 'n' -and -not $Body.ContainsKey('deliveryIdentifier') }
    }
} }
