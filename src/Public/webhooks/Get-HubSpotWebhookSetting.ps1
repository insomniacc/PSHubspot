function Get-HubSpotWebhookSetting {
    <#
    .SYNOPSIS
        Retrieves an app's webhook settings
    .DESCRIPTION
        Returns the URL HubSpot sends an app's webhook events to, and how many requests it sends at once.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey). HubSpot returns 404 when the app has no webhook settings.
    .OUTPUTS
        PSCustomObject. targetUrl, throttling (maxConcurrentRequests), createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotWebhookSetting -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/settings" -UseDeveloperApiKey
}
