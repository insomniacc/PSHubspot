function Send-HubSpotCustomChannelMessage {
    <#
    .SYNOPSIS
        Publishes a message of a custom channel into HubSpot
    .DESCRIPTION
        Adds a message received by (INCOMING) or sent from (OUTGOING) a channel account to the account's inbox, threaded by -IntegrationThreadId or by delivery identifier, depending on the channel's threadingModel.
        Senders and recipients are hashtables with a deliveryIdentifier and an optional name, e.g @{ name = 'Jane'; deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' } }.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The new message.
    .EXAMPLE
        $Customer = @{ name = 'Jane'; deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' } }
        $Support = @{ deliveryIdentifier = @{ type = 'HS_PHONE_NUMBER'; value = '+15555550199' } }
        Send-HubSpotCustomChannelMessage -ChannelId 4137455 -ChannelAccountId 4728149500 -Direction INCOMING -Text 'Where is my order?' -Senders $Customer -Recipients $Support -IntegrationThreadId 'conv-42'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The custom channel's ID
        $ChannelId,
        [Parameter(Mandatory)]
        [string]
        #The channel account the message was received by or sent from
        $ChannelAccountId,
        [Parameter(Mandatory)]
        [ValidateSet('INCOMING', 'OUTGOING')]
        [string]
        #Whether the message was received or sent
        $Direction,
        [Parameter(Mandatory)]
        [string]
        #The plain text
        $Text,
        [Parameter(Mandatory)]
        [object[]]
        #Who sent the message
        $Senders,
        [Parameter(Mandatory)]
        [object[]]
        #Who the message was sent to
        $Recipients,
        [Parameter()]
        [string]
        #The text as HTML
        $RichText,
        [Parameter()]
        [string]
        #The conversation's ID in the messaging service, for channels threaded by INTEGRATION_THREAD_ID
        $IntegrationThreadId,
        [Parameter()]
        [datetime]
        #When the message was sent, by default now
        $Timestamp = (Get-Date),
        [Parameter()]
        [object[]]
        #Attachments, e.g @{ type = 'FILE'; fileId = '123'; fileUsageType = 'IMAGE' }
        $Attachments = @(),
        [Parameter()]
        [hashtable]
        #Other fields of the message, e.g @{ inReplyToId = 'abc'; integrationIdempotencyId = 'msg-1'; associateWithContactId = 101 }
        $Properties
    )

    $Body = @{ channelAccountId = $ChannelAccountId; messageDirection = $Direction; text = $Text; senders = @($Senders); recipients = @($Recipients); attachments = @($Attachments); timestamp = $Timestamp.ToUniversalTime().ToString('o') }
    if($RichText){ $Body.richText = $RichText }
    if($IntegrationThreadId){ $Body.integrationThreadId = $IntegrationThreadId }
    if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
    if($PSCmdlet.ShouldProcess("custom channel $ChannelId", "Publish $Direction message")){
        Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/messages" -Method Post -Body $Body
    }
}
