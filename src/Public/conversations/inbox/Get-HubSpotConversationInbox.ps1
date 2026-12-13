function Get-HubSpotConversationInbox {
    <#
    .SYNOPSIS
        Retrieves the conversation inboxes of the account
    .DESCRIPTION
        Returns every inbox (including help desks), or one by ID.
    .OUTPUTS
        PSCustomObject. id, name, type (INBOX or HELP_DESK), createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotConversationInbox
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('inboxId')]
        [string]
        #The inbox ID, by default all inboxes are returned
        $Id,
        [Parameter()]
        [switch]
        #Returns archived inboxes
        $Archived
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/inboxes/$Id" -Query @{ archived = $Archived.IsPresent }
        }else{
            Invoke-HubSpotRestMethod -Uri 'conversations/conversations/2026-09/inboxes' -Query @{ archived = $Archived.IsPresent; limit = 100 } -Paginate
        }
    }
}
