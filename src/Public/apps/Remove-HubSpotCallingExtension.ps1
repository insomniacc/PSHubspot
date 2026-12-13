function Remove-HubSpotCallingExtension {
    <#
    .SYNOPSIS
        Deletes an app's calling extension settings
    .DESCRIPTION
        Deletes the calling extension settings of an app, or its channel connection settings.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotCallingExtension -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/calling-sdk
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter()]
        [ValidateSet('Settings', 'ChannelConnection')]
        [string]
        #Which settings to delete
        $Type = 'Settings'
    )

    if($PSCmdlet.ShouldProcess("app $AppId", "Delete calling extension $Type")){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/calling/2026-09/$AppId/settings$(if($Type -eq 'ChannelConnection'){ '/channel-connection' })" -Method Delete -UseDeveloperApiKey
    }
}
