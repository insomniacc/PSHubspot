function Set-HubSpotMediaBridge {
    <#
    .SYNOPSIS
        Sets a media bridge app's name and settings
    .DESCRIPTION
        Sets the media bridge provider name of an app, the module name, and whether imports are allowed when the app is disconnected.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The app ID and name.
    .EXAMPLE
        Set-HubSpotMediaBridge -AppId 123456 -Name 'My video platform'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The provider name shown in HubSpot
        $Name,
        [Parameter()]
        [string]
        #The module name
        $ModuleName,
        [Parameter()]
        [bool]
        #Whether media can still be imported when the app is disconnected
        $AllowImportOnDisconnect,
        [Parameter()]
        [switch]
        #Registers the app as a media bridge provider: an app that is already registered keeps its settings
        $Register
    )

    $Body = @{ name = $Name; updatedAt = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() }
    if($ModuleName){ $Body.moduleName = $ModuleName }
    if($PSBoundParameters.ContainsKey('AllowImportOnDisconnect')){ $Body.allowImportOnDisconnect = $AllowImportOnDisconnect }
    if($Register){
        if($PSCmdlet.ShouldProcess("media bridge app $AppId", 'Register')){
            Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/register" -Method Post -Body $Body -UseDeveloperApiKey
        }
    }elseif($PSCmdlet.ShouldProcess("media bridge app $AppId", 'Update settings')){
        Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings" -Method Put -Body $Body -UseDeveloperApiKey
    }
}
