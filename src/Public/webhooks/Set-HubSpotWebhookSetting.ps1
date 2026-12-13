function Set-HubSpotWebhookSetting {
    <#
    .SYNOPSIS
        Sets where an app's webhook events are sent
    .DESCRIPTION
        Sets the URL HubSpot sends an app's webhook events to, and how many requests it sends at once.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Set-HubSpotWebhookSetting -AppId 123456 -TargetUrl 'https://example.com/hubspot-webhooks' -MaxConcurrentRequests 10
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The URL to send webhook events to
        $TargetUrl,
        [Parameter(Mandatory)]
        [int]
        #The most requests HubSpot sends to the URL at once
        $MaxConcurrentRequests
    )

    if($PSCmdlet.ShouldProcess("app $AppId", "Send webhooks to $TargetUrl")){
        Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/settings" -Method Put -Body @{ targetUrl = $TargetUrl; throttling = @{ maxConcurrentRequests = $MaxConcurrentRequests } } -UseDeveloperApiKey
    }
}
