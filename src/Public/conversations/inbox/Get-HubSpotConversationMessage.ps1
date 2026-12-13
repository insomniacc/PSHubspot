function Get-HubSpotConversationMessage {
    <#
    .SYNOPSIS
        Retrieves the messages of a conversation thread
    .DESCRIPTION
        Returns a thread's messages and comments, or one message by ID. -OriginalContent returns a message's original, unaltered text and rich text.
    .OUTPUTS
        PSCustomObject. id, type, text, richText, senders, recipients, channelId, channelAccountId, direction, status, truncationStatus and createdAt.
    .EXAMPLE
        Get-HubSpotConversationMessage -ThreadId 7890
    .EXAMPLE
        Get-HubSpotConversationThread -ContactId 101 | Get-HubSpotConversationMessage
    .EXAMPLE
        Get-HubSpotConversationMessage -ThreadId 7890 -Id abc123 -OriginalContent
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The thread ID
        $ThreadId,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Id')]
        [string]
        #The message ID
        $Id,
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns the message's original content
        $OriginalContent,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Properties to sort by, e.g -createdAt
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of messages to return
        $Limit = 0,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Returns archived messages
        $Archived,
        [Parameter()]
        [string]
        #A property to return
        $Property
    )

    process {
        $Uri = "conversations/conversations/2026-09/threads/$ThreadId/messages"
        if($Id){
            Invoke-HubSpotRestMethod -Uri "$Uri/$Id$(if($OriginalContent){ '/original-content' })" -Query @{ property = $Property }
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri -Query @{ sort = $Sort; property = $Property; archived = $Archived.IsPresent; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
