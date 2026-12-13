function Get-HubSpotConversationChannelAccount {
    <#
    .SYNOPSIS
        Retrieves the channel accounts connected to inboxes
    .DESCRIPTION
        Returns the accounts (e.g an email address or a chat widget) connected to the account's inboxes, optionally of some channels or inboxes, or one by ID.
    .OUTPUTS
        PSCustomObject. id, name, channelId, inboxId, active, authorized, deliveryIdentifier, createdAt and archived.
    .EXAMPLE
        Get-HubSpotConversationChannelAccount -InboxId 948000000
    .EXAMPLE
        Get-HubSpotConversationChannelAccount -ChannelId 1002
        Returns the connected email accounts
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id')]
        [string]
        #The channel account ID
        $Id,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Returns the accounts of these channels
        $ChannelId,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Returns the accounts of these inboxes
        $InboxId,
        [Parameter()]
        [switch]
        #Returns archived accounts
        $Archived
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/channel-accounts/$Id" -Query @{ archived = $Archived.IsPresent }
        }else{
            Invoke-HubSpotRestMethod -Uri 'conversations/conversations/2026-09/channel-accounts' -Query @{ channelId = $ChannelId; inboxId = $InboxId; archived = $Archived.IsPresent; limit = 100 } -Paginate
        }
    }
}
