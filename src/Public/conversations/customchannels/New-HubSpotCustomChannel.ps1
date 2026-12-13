function New-HubSpotCustomChannel {
    <#
    .SYNOPSIS
        Creates a custom conversation channel for an app
    .DESCRIPTION
        Creates a channel that connects a messaging service to HubSpot inboxes. HubSpot sends the messages written in HubSpot to -WebhookUrl.
        -Capabilities says what the channel supports: deliveryIdentifierTypes (HS_EMAIL_ADDRESS, HS_PHONE_NUMBER, CHANNEL_SPECIFIC_OPAQUE_ID) is required; also richText, allowInlineImages, allowOutgoingMessages, outgoingAttachmentTypes (FILE, QUICK_REPLIES), allowedFileAttachmentMimeTypes, maxFileAttachmentCount, maxFileAttachmentSizeBytes, maxTotalFileAttachmentSizeBytes and threadingModel (INTEGRATION_THREAD_ID or DELIVERY_IDENTIFIER).
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The new channel, including its id.
    .EXAMPLE
        New-HubSpotCustomChannel -AppId 123456 -Name 'SMS' -WebhookUrl 'https://example.com/hubspot' -Capabilities @{ deliveryIdentifierTypes = @('HS_PHONE_NUMBER'); threadingModel = 'DELIVERY_IDENTIFIER' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The channel name
        $Name,
        [Parameter(Mandatory)]
        [hashtable]
        #What the channel supports, see the description
        $Capabilities,
        [Parameter()]
        [string]
        #The URL HubSpot sends outgoing messages and channel account events to
        $WebhookUrl,
        [Parameter()]
        [string]
        #The channel's description
        $Description,
        [Parameter()]
        [string]
        #The URL of the channel's logo
        $LogoUrl,
        [Parameter()]
        [string]
        #The URL HubSpot sends users to when they connect an account to an inbox
        $AccountConnectionRedirectUrl
    )

    $Body = @{ name = $Name; capabilities = $Capabilities }
    if($WebhookUrl){ $Body.webhookUrl = $WebhookUrl }
    if($Description){ $Body.channelDescription = $Description }
    if($LogoUrl){ $Body.channelLogoUrl = $LogoUrl }
    if($AccountConnectionRedirectUrl){ $Body.channelAccountConnectionRedirectUrl = $AccountConnectionRedirectUrl }
    if($PSCmdlet.ShouldProcess("app $AppId", "Create custom channel $Name")){
        Invoke-HubSpotRestMethod -Uri 'conversations/custom-channels/2026-09' -Method Post -Query @{ appId = $AppId } -Body $Body -UseDeveloperApiKey
    }
}
