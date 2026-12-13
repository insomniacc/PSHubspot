function Set-HubSpotConversationThread {
    <#
    .SYNOPSIS
        Updates a conversation thread
    .DESCRIPTION
        Opens or closes a thread, assigns it to a user (by actor ID) or unassigns it, or restores an archived thread.
    .OUTPUTS
        PSCustomObject. The updated thread.
    .EXAMPLE
        Set-HubSpotConversationThread -Id 7890 -Status CLOSED
    .EXAMPLE
        Get-HubSpotConversationThread -InboxId 948000000 -Status OPEN | Set-HubSpotConversationThread -AssigneeId A-12345
    .EXAMPLE
        Set-HubSpotConversationThread -Id 7890 -Restore
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('threadId')]
        [string]
        #The thread ID
        $Id,
        [Parameter()]
        [ValidateSet('OPEN', 'CLOSED')]
        [string]
        #The new status
        $Status,
        [Parameter()]
        [string]
        #Assigns the thread to this actor, e.g A-12345 for user 12345
        $AssigneeId,
        [Parameter()]
        [switch]
        #Removes the thread's assignee
        $Unassign,
        [Parameter()]
        [switch]
        #Restores an archived thread
        $Restore
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("thread $Id", 'Update')){ return }
        $Uri = "conversations/conversations/2026-09/threads/$Id"
        if($Restore){ Invoke-HubSpotRestMethod -Uri $Uri -Method Patch -Query @{ archived = $true } -Body @{ archived = $false } | Out-Null }
        if($Unassign){ Invoke-HubSpotRestMethod -Uri "$Uri/assignee" -Method Delete }
        if($AssigneeId){ Invoke-HubSpotRestMethod -Uri "$Uri/assignee" -Method Put -Body @{ actorId = $AssigneeId } | Out-Null }
        if($Status){ Invoke-HubSpotRestMethod -Uri $Uri -Method Patch -Body @{ status = $Status } | Out-Null }
        Invoke-HubSpotRestMethod -Uri $Uri
    }
}
