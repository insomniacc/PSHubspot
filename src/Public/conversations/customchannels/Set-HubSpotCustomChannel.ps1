function Set-HubSpotCustomChannel {
    <#
    .SYNOPSIS
        Updates a custom conversation channel
    .DESCRIPTION
        Changes the name, webhook URL, capabilities, description, logo or account connection URL of an app's custom channel. Only the given settings change.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The updated channel.
    .EXAMPLE
        Set-HubSpotCustomChannel -AppId 123456 -Id 4137455 -Description 'Text messages'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('channelId')]
        [string]
        #The channel ID
        $Id,
        [Parameter()]
        [string]
        #The channel name
        $Name,
        [Parameter()]
        [hashtable]
        #What the channel supports, see New-HubSpotCustomChannel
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

    process {
        $Body = @{}
        $Fields = @{ Name = 'name'; Capabilities = 'capabilities'; WebhookUrl = 'webhookUrl'; Description = 'channelDescription'; LogoUrl = 'channelLogoUrl'; AccountConnectionRedirectUrl = 'channelAccountConnectionRedirectUrl' }
        foreach($Key in $Fields.Keys){ if($PSBoundParameters.ContainsKey($Key)){ $Body[$Fields[$Key]] = $PSBoundParameters[$Key] } }
        if($PSCmdlet.ShouldProcess("custom channel $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$Id" -Method Patch -Query @{ appId = $AppId } -Body $Body -UseDeveloperApiKey
        }
    }
}
