function Get-HubSpotMediaBridgeEventVisibility {
    <#
    .SYNOPSIS
        Retrieves where a media bridge app's events are shown
    .DESCRIPTION
        Returns, for each media event type of the app, whether its events are shown in timelines, reporting and workflows.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. eventType, showInTimeline, showInReporting, showInWorkflows and updatedAt.
    .EXAMPLE
        Get-HubSpotMediaBridgeEventVisibility -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/get-event-visibility
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    (Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/event-visibility" -UseDeveloperApiKey).visibilitySettings
}
