function Send-HubSpotConversationMessage {
    <#
    .SYNOPSIS
        Sends a message or adds a comment to a conversation thread
    .DESCRIPTION
        -Comment adds an internal comment to the thread. Otherwise the message is sent to the recipients, through a channel account, from a user's actor ID.
        Recipients are hashtables with a deliveryIdentifier and recipientField, e.g @{ deliveryIdentifier = @{ type = 'HS_EMAIL_ADDRESS'; value = 'jane@example.com' }; recipientField = 'TO' }; to reply, use the sender of the thread's last incoming message, see Get-HubSpotConversationMessage.
    .OUTPUTS
        PSCustomObject. The new message or comment.
    .EXAMPLE
        Send-HubSpotConversationMessage -ThreadId 7890 -Text 'Escalated to billing' -Comment
    .EXAMPLE
        $Last = Get-HubSpotConversationMessage -ThreadId 7890 | Where-Object direction -eq INCOMING | Select-Object -Last 1
        Send-HubSpotConversationMessage -ThreadId 7890 -Text 'Thanks, we are on it.' -ChannelId $Last.channelId -ChannelAccountId $Last.channelAccountId -SenderActorId A-12345 -Recipients @{ deliveryIdentifier = $Last.senders[0].deliveryIdentifier; recipientField = 'TO' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Message')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The thread ID
        $ThreadId,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The plain text
        $Text,
        [Parameter()]
        [string]
        #The text as HTML
        $RichText,
        [Parameter(Mandatory, ParameterSetName = 'Comment')]
        [switch]
        #Adds an internal comment instead
        $Comment,
        [Parameter(Mandatory, ParameterSetName = 'Message')]
        [string]
        #The channel to send through, e.g the thread's originalChannelId
        $ChannelId,
        [Parameter(Mandatory, ParameterSetName = 'Message')]
        [string]
        #The channel account to send from, e.g the thread's originalChannelAccountId
        $ChannelAccountId,
        [Parameter(Mandatory, ParameterSetName = 'Message')]
        [string]
        #The sending user's actor ID, e.g A-12345
        $SenderActorId,
        [Parameter(Mandatory, ParameterSetName = 'Message')]
        [object[]]
        #The recipients, each with a deliveryIdentifier and recipientField, e.g TO
        $Recipients,
        [Parameter(ParameterSetName = 'Message')]
        [string]
        #The subject, for email
        $Subject,
        [Parameter()]
        [object[]]
        #Attachments, e.g @{ type = 'FILE'; fileId = '123' }
        $Attachments = @()
    )

    process {
        $Body = @{ type = 'MESSAGE'; text = $Text; attachments = @($Attachments) }
        if($RichText){ $Body.richText = $RichText }
        if($Comment){
            $Body.type = 'COMMENT'
        }else{
            $Body += @{ channelId = $ChannelId; channelAccountId = $ChannelAccountId; senderActorId = $SenderActorId; recipients = @($Recipients) }
            if($Subject){ $Body.subject = $Subject }
        }
        if($PSCmdlet.ShouldProcess("thread $ThreadId", $(if($Comment){ 'Add comment' }else{ 'Send message' }))){
            Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/threads/$ThreadId/messages" -Method Post -Body $Body
        }
    }
}
