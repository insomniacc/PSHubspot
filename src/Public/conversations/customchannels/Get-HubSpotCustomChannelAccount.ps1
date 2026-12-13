function Get-HubSpotCustomChannelAccount {
    <#
    .SYNOPSIS
        Retrieves the accounts connected to a custom channel
    .DESCRIPTION
        Returns the channel accounts of a custom channel in the account, optionally by delivery identifier, or one by ID.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. id, name, channelId, inboxId, active, authorized, deliveryIdentifier and createdAt.
    .EXAMPLE
        Get-HubSpotCustomChannelAccount -ChannelId 4137455
    .EXAMPLE
        Get-HubSpotCustomChannelAccount -ChannelId 4137455 -DeliveryIdentifierType HS_PHONE_NUMBER -DeliveryIdentifierValue '+15555550100'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The custom channel's ID
        $ChannelId,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Id')]
        [string]
        #The channel account ID
        $Id,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('HS_EMAIL_ADDRESS', 'HS_PHONE_NUMBER', 'HS_SHORT_CODE', 'CHANNEL_SPECIFIC_OPAQUE_ID')]
        [string[]]
        #Returns the accounts with these delivery identifier types
        $DeliveryIdentifierType,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Returns the accounts with these delivery identifiers, e.g phone numbers
        $DeliveryIdentifierValue,
        [Parameter()]
        [switch]
        #Returns archived accounts
        $Archived
    )

    $Uri = "conversations/custom-channels/2026-09/$ChannelId/channel-accounts"
    if($Id){
        Invoke-HubSpotRestMethod -Uri "$Uri/$Id" -Query @{ archived = $Archived.IsPresent }
    }else{
        Invoke-HubSpotRestMethod -Uri $Uri -Query @{ deliveryIdentifierType = $DeliveryIdentifierType; deliveryIdentifierValue = $DeliveryIdentifierValue; archived = $Archived.IsPresent; limit = 100 } -Paginate
    }
}
