function Set-HubSpotCustomChannelStagingToken {
    <#
    .SYNOPSIS
        Completes the account details while a user connects a custom channel account
    .DESCRIPTION
        When a user connects an account of a custom channel to an inbox, HubSpot sends them to the channel's account connection URL with an accountToken. This sets the account's name and delivery identifier for that token, before the user is sent back to HubSpot's redirectUrl.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The staging token.
    .EXAMPLE
        Set-HubSpotCustomChannelStagingToken -ChannelId 4137455 -AccountToken $Token -AccountName 'Support SMS' -DeliveryIdentifier @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The custom channel's ID
        $ChannelId,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The accountToken HubSpot sent to the account connection URL
        $AccountToken,
        [Parameter()]
        [string]
        #The account's name
        $AccountName,
        [Parameter()]
        [hashtable]
        #The account's delivery identifier, e.g @{ type = 'HS_PHONE_NUMBER'; value = '+15555550100' }
        $DeliveryIdentifier
    )

    $Body = @{}
    if($AccountName){ $Body.accountName = $AccountName }
    if($DeliveryIdentifier){ $Body.deliveryIdentifier = $DeliveryIdentifier }
    if($PSCmdlet.ShouldProcess("custom channel $ChannelId staging token", 'Update')){
        Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/channel-account-staging-tokens/$AccountToken" -Method Patch -Body $Body
    }
}
