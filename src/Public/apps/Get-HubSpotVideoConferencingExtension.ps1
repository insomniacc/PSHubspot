function Get-HubSpotVideoConferencingExtension {
    <#
    .SYNOPSIS
        Retrieves an app's video conferencing extension settings
    .DESCRIPTION
        Returns the webhook URLs HubSpot calls to create, update and delete an app's video meetings.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Get-HubSpotVideoConferencingExtension -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/video-conferencing-extension/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    Invoke-HubSpotRestMethod -Uri "crm/extensions/videoconferencing/2026-09/settings/$AppId" -UseDeveloperApiKey
}
