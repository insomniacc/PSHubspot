function Get-HubSpotConversationChannel {
    <#
    .SYNOPSIS
        Retrieves the conversation channels
    .DESCRIPTION
        Returns the channels messages can come through (e.g LIVE_CHAT, EMAIL, FORMS, custom channels), or one by ID.
    .OUTPUTS
        PSCustomObject. id and name.
    .EXAMPLE
        Get-HubSpotConversationChannel
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('channelId')]
        [string]
        #The channel ID, by default all channels are returned
        $Id
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/channels/$Id"
        }else{
            Invoke-HubSpotRestMethod -Uri 'conversations/conversations/2026-09/channels' -Query @{ limit = 100 } -Paginate
        }
    }
}
