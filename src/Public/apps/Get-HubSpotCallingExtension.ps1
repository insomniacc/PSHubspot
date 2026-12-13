function Get-HubSpotCallingExtension {
    <#
    .SYNOPSIS
        Retrieves an app's calling extension settings
    .DESCRIPTION
        Returns the calling extension settings of an app, or its channel connection or call recording settings.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Get-HubSpotCallingExtension -AppId 123456
    .EXAMPLE
        Get-HubSpotCallingExtension -AppId 123456 -Type Recording
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/calling-sdk
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter()]
        [ValidateSet('Settings', 'ChannelConnection', 'Recording')]
        [string]
        #Which settings to return
        $Type = 'Settings'
    )

    $Path = @{ Settings = ''; ChannelConnection = '/channel-connection'; Recording = '/recording' }[$Type]
    Invoke-HubSpotRestMethod -Uri "crm/extensions/calling/2026-09/$AppId/settings$Path" -UseDeveloperApiKey
}
