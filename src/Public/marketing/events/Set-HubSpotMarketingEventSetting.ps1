function Set-HubSpotMarketingEventSetting {
    <#
    .SYNOPSIS
        Sets an app's marketing event settings
    .DESCRIPTION
        Sets the URL HubSpot links to for the details of an app's marketing events.
        Uses the developer API key (Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Set-HubSpotMarketingEventSetting -AppId 1234 -EventDetailsUrl 'https://example.com/events'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [long]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The event details URL
        $EventDetailsUrl
    )

    if($PSCmdlet.ShouldProcess("app $AppId", 'Set marketing event settings')){
        Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/$AppId/settings" -Method Post -Body @{ eventDetailsUrl = $EventDetailsUrl } -UseDeveloperApiKey
    }
}
