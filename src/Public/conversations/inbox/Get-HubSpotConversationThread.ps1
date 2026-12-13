function Get-HubSpotConversationThread {
    <#
    .SYNOPSIS
        Retrieves conversation threads
    .DESCRIPTION
        Returns threads, optionally of some inboxes, a status, or associated with a contact or ticket, or one thread by ID.
    .OUTPUTS
        PSCustomObject. id, status, inboxId, originalChannelId, originalChannelAccountId, associatedContactId, assignedTo, latestMessageTimestamp, threadAssociations, createdAt and closedAt.
    .EXAMPLE
        Get-HubSpotConversationThread -InboxId 948000000 -Status OPEN
    .EXAMPLE
        Get-HubSpotConversationThread -ContactId 101 -Association TICKET
        Returns a contact's threads that are associated with tickets
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('threadId')]
        [string]
        #The thread ID
        $Id,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Returns the threads of these inboxes
        $InboxId,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('OPEN', 'CLOSED')]
        [string]
        #Returns the threads with this status
        $Status,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Returns the threads of this contact (HubSpot refuses it with -InboxId)
        $ContactId,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Returns the threads of this ticket
        $TicketId,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Returns the threads with a message after this time
        $LatestMessageAfter,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Properties to sort by, e.g -latestMessageTimestamp
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of threads to return
        $Limit = 0,
        [Parameter()]
        [string[]]
        #Returns only threads associated with these object types (TICKET)
        $Association,
        [Parameter()]
        [string]
        #A property to return
        $Property,
        [Parameter()]
        [switch]
        #Returns archived threads
        $Archived
    )

    process {
        if($Id){
            return Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/threads/$Id" -Query @{ association = $Association; property = $Property; archived = $Archived.IsPresent }
        }
        $Query = @{ inboxId = $InboxId; threadStatus = $Status; associatedContactId = $ContactId; associatedTicketId = $TicketId; sort = $Sort; association = $Association; property = $Property; archived = $Archived.IsPresent; limit = 100 }
        if($LatestMessageAfter){ $Query.latestMessageTimestampAfter = $LatestMessageAfter.ToUniversalTime().ToString('o') }
        Invoke-HubSpotRestMethod -Uri 'conversations/conversations/2026-09/threads' -Query $Query -Paginate -Limit $Limit
    }
}
