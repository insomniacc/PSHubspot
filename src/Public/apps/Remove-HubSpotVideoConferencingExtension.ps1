function Remove-HubSpotVideoConferencingExtension {
    <#
    .SYNOPSIS
        Deletes an app's video conferencing extension settings
    .DESCRIPTION
        Deletes the video conferencing extension settings of an app. Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotVideoConferencingExtension -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/video-conferencing-extension/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    if($PSCmdlet.ShouldProcess("app $AppId", 'Delete video conferencing extension')){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/videoconferencing/2026-09/settings/$AppId" -Method Delete -UseDeveloperApiKey
    }
}
