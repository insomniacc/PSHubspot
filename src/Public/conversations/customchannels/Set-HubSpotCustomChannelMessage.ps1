function Set-HubSpotCustomChannelMessage {
    <#
    .SYNOPSIS
        Updates the delivery status of a custom channel message
    .DESCRIPTION
        Tells HubSpot whether a message written in HubSpot was sent, read or failed to send through the messaging service.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The updated message.
    .EXAMPLE
        Set-HubSpotCustomChannelMessage -ChannelId 4137455 -Id abc123 -Status FAILED -ErrorMessage 'Number unreachable'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The custom channel's ID
        $ChannelId,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The message ID
        $Id,
        [Parameter(Mandatory)]
        [ValidateSet('SENT', 'READ', 'FAILED')]
        [string]
        #The delivery status
        $Status,
        [Parameter()]
        [string]
        #Why the message failed
        $ErrorMessage
    )

    process {
        $Body = @{ statusType = $Status }
        if($ErrorMessage){ $Body.errorMessage = $ErrorMessage }
        if($PSCmdlet.ShouldProcess("custom channel message $Id", "Set status $Status")){
            Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/messages/$Id" -Method Patch -Body $Body
        }
    }
}
