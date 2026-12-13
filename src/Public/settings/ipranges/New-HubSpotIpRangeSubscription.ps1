function New-HubSpotIpRangeSubscription {
    <#
    .SYNOPSIS
        Subscribes a webhook URL to IP range changes
    .DESCRIPTION
        Adds a webhook URL to an app, notified when HubSpot's IP ranges change.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The new subscription.
    .EXAMPLE
        New-HubSpotIpRangeSubscription -AppId 123456 -WebhookUrl 'https://example.com/hubspot-ip-ranges'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The URL to notify
        $WebhookUrl
    )

    if($PSCmdlet.ShouldProcess("app $AppId IP range subscription $WebhookUrl", 'Create')){
        Invoke-HubSpotRestMethod -Uri "meta/network-origins/2026-09/ip-ranges/webhook-subscriptions/$AppId" -Method Post -Body @{ webhookUrl = $WebhookUrl } -UseDeveloperApiKey
    }
}
