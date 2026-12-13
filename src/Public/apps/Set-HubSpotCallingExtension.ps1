function Set-HubSpotCallingExtension {
    <#
    .SYNOPSIS
        Creates or updates an app's calling extension settings
    .DESCRIPTION
        Updates the given calling extension settings of an app, or creates them with -New.
        -Type ChannelConnection and Recording set the app's channel connection (-Url, -IsReady) and call recording (-Url) settings instead.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Set-HubSpotCallingExtension -AppId 123456 -New -Name 'Acme Phone' -Url 'https://phone.example.com' -Width 400 -Height 600 -IsReady $true
    .EXAMPLE
        Set-HubSpotCallingExtension -AppId 123456 -Type Recording -New -Url 'https://phone.example.com/recordings'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/calling-sdk
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter()]
        [ValidateSet('Settings', 'ChannelConnection', 'Recording')]
        [string]
        #Which settings to set
        $Type = 'Settings',
        [Parameter()]
        [switch]
        #Creates the settings instead of updating them
        $New,
        [Parameter()]
        [string]
        #The calling widget's name
        $Name,
        [Parameter()]
        [string]
        #The calling widget's URL; for ChannelConnection the connection URL, for Recording the URL HubSpot gets recordings from
        $Url,
        [Parameter()]
        [int]
        #The calling widget's width in pixels
        $Width,
        [Parameter()]
        [int]
        #The calling widget's height in pixels
        $Height,
        [Parameter()]
        [bool]
        #Whether the extension is ready for production
        $IsReady,
        [Parameter()]
        [bool]
        #Whether calls can be placed from custom object records
        $SupportsCustomObjects,
        [Parameter()]
        [bool]
        #Whether the app receives inbound calls
        $SupportsInboundCalling,
        [Parameter()]
        [bool]
        #Whether the app opens in a calling window rather than the call panel
        $UsesCallingWindow,
        [Parameter()]
        [bool]
        #Whether the app is controlled remotely
        $UsesRemote
    )

    $Body = @{}
    $Fields = @{ Name = 'name'; Url = 'url'; Width = 'width'; Height = 'height'; IsReady = 'isReady'; SupportsCustomObjects = 'supportsCustomObjects'; SupportsInboundCalling = 'supportsInboundCalling'; UsesCallingWindow = 'usesCallingWindow'; UsesRemote = 'usesRemote' }
    foreach($Parameter in $Fields.Keys){
        if($PSBoundParameters.ContainsKey($Parameter)){ $Body[$Fields[$Parameter]] = $PSBoundParameters[$Parameter] }
    }
    $Path = @{ Settings = ''; ChannelConnection = '/channel-connection'; Recording = '/recording' }[$Type]
    if($Type -eq 'Recording'){ $Body = @{ urlToRetrieveAuthedRecording = $Url } }

    if($PSCmdlet.ShouldProcess("app $AppId", "$(if($New){ 'Create' }else{ 'Update' }) calling extension $Type")){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/calling/2026-09/$AppId/settings$Path" -Method $(if($New){ 'Post' }else{ 'Patch' }) -Body $Body -UseDeveloperApiKey
    }
}
