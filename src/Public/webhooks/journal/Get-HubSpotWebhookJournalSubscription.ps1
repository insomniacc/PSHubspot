function Get-HubSpotWebhookJournalSubscription {
    <#
    .SYNOPSIS
        Retrieves the subscriptions of an app's webhooks journal
    .DESCRIPTION
        Returns the subscriptions that decide which events are written to the journal, or one by ID.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. The subscriptions.
    .EXAMPLE
        Get-HubSpotWebhookJournalSubscription
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The subscription ID, by default all subscriptions are returned
        $Id
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "webhooks-journal/subscriptions/2026-09/$Id"
        }else{
            (Invoke-HubSpotRestMethod -Uri 'webhooks-journal/subscriptions/2026-09').results
        }
    }
}
