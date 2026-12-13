function Get-HubSpotMarketingEventSetting {
    <#
    .SYNOPSIS
        Retrieves an app's marketing event settings
    .DESCRIPTION
        Returns the URL HubSpot links to for the details of an app's marketing events. Uses the developer API key (Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings, with eventDetailsUrl.
    .EXAMPLE
        Get-HubSpotMarketingEventSetting -AppId 1234
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [long]
        #The app's ID
        $AppId
    )

    Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/$AppId/settings" -UseDeveloperApiKey
}
