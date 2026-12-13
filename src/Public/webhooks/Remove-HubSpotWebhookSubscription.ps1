function Remove-HubSpotWebhookSubscription {
    <#
    .SYNOPSIS
        Deletes an app's webhook subscriptions
    .DESCRIPTION
        Unsubscribes an app from webhook events.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotWebhookSubscription -AppId 123456 -Id 8972756
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string[]]
        #The subscription IDs
        $Id
    )

    process {
        foreach($SubscriptionId in $Id){
            if($PSCmdlet.ShouldProcess("app $AppId subscription $SubscriptionId", 'Delete')){
                Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions/$SubscriptionId" -Method Delete -UseDeveloperApiKey
            }
        }
    }
}
