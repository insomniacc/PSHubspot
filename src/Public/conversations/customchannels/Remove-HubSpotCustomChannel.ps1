function Remove-HubSpotCustomChannel {
    <#
    .SYNOPSIS
        Archives a custom conversation channel
    .DESCRIPTION
        Archives an app's custom channel.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotCustomChannel -AppId 123456 -Id 4137455
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('channelId')]
        [string]
        #The channel ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("custom channel $Id", 'Archive')){
            Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$Id" -Method Delete -Query @{ appId = $AppId } -UseDeveloperApiKey
        }
    }
}
