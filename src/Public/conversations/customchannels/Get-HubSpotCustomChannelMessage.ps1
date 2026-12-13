function Get-HubSpotCustomChannelMessage {
    <#
    .SYNOPSIS
        Retrieves a message of a custom channel
    .DESCRIPTION
        Returns a message of a custom channel by ID.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The message.
    .EXAMPLE
        Get-HubSpotCustomChannelMessage -ChannelId 4137455 -Id abc123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The custom channel's ID
        $ChannelId,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The message ID
        $Id
    )

    process {
        Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/messages/$Id"
    }
}
