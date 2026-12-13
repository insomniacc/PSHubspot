function Set-HubSpotCustomChannelAccount {
    <#
    .SYNOPSIS
        Updates an account of a custom channel
    .DESCRIPTION
        Renames a channel account, or authorizes or deauthorizes it.
        Uses the access token of the app that owns the channel, installed in the account.
    .OUTPUTS
        PSCustomObject. The updated channel account.
    .EXAMPLE
        Set-HubSpotCustomChannelAccount -ChannelId 4137455 -Id 4728149500 -Authorized $false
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
        #The channel account ID
        $Id,
        [Parameter()]
        [string]
        #The account's name
        $Name,
        [Parameter()]
        [bool]
        #Whether the account can send and receive messages
        $Authorized
    )

    process {
        $Body = @{}
        if($Name){ $Body.name = $Name }
        if($PSBoundParameters.ContainsKey('Authorized')){ $Body.authorized = $Authorized }
        if($PSCmdlet.ShouldProcess("custom channel account $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$ChannelId/channel-accounts/$Id" -Method Patch -Body $Body
        }
    }
}
