function Get-HubSpotCustomChannel {
    <#
    .SYNOPSIS
        Retrieves an app's custom conversation channels
    .DESCRIPTION
        Returns the custom channels of an app, or one by ID. New channels take about a minute to show up.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. id, name, webhookUrl, capabilities, channelDescription, channelLogoUrl, channelAccountConnectionRedirectUrl and createdAt.
    .EXAMPLE
        Get-HubSpotCustomChannel -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/custom-channels/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('channelId')]
        [string]
        #The channel ID, by default all the app's channels are returned
        $Id
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "conversations/custom-channels/2026-09/$Id" -Query @{ appId = $AppId } -UseDeveloperApiKey
        }else{
            Invoke-HubSpotRestMethod -Uri 'conversations/custom-channels/2026-09' -Query @{ appId = $AppId; limit = 100 } -Paginate -UseDeveloperApiKey
        }
    }
}
