function New-HubSpotCustomChannelAccount {
    <#
    .SYNOPSIS
        Connects an account of a custom channel to an inbox
    .DESCRIPTION
        Creates a channel account, e.g a phone number of an SMS channel, in an inbox of the account.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The new channel account, including its id.
    .EXAMPLE
        New-HubSpotCustomChannelAccount -ChannelId 4137455 -InboxId 948000000 -Name 'Support SMS' -DeliveryIdentifier @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' }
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
        #The inbox to connect the account to
        $InboxId,
        [Parameter(Mandatory)]
        [string]
        #The account's name
        $Name,
        [Parameter()]
        [hashtable]
        #The account's delivery identifier, e.g @{ type = 'HS_EMAIL_ADDRESS'; value = 'support@example.com' }
        $DeliveryIdentifier,
        [Parameter()]
        [bool]
        #Whether the account can send and receive messages
        $Authorized = $true
    )

    $Body = @{ inboxId = $InboxId; name = $Name; authorized = $Authorized }
    if($DeliveryIdentifier){ $Body.deliveryIdentifier = $DeliveryIdentifier }
    if($PSCmdlet.ShouldProcess("custom channel $ChannelId", "Connect account $Name")){
        Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/channel-accounts" -Method Post -Body $Body
    }
}
