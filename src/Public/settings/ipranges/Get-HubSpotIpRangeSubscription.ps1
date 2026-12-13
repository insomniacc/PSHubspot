function Get-HubSpotIpRangeSubscription {
    <#
    .SYNOPSIS
        Retrieves the IP range change subscriptions of an app
    .DESCRIPTION
        Returns the webhook URLs that are notified when HubSpot's IP ranges change.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. id, appId, webhookUrl, portalId, createdByUserId, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotIpRangeSubscription -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The app's ID
        $AppId
    )

    process {
        (Invoke-HubSpotRestMethod -Uri "meta/network-origins/2026-09/ip-ranges/webhook-subscriptions/$AppId" -UseDeveloperApiKey).results
    }
}
