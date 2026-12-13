function Get-HubSpotWebhookJournalFilter {
    <#
    .SYNOPSIS
        Retrieves the filters of webhooks journal subscriptions
    .DESCRIPTION
        Returns the filters of a journal subscription, or one filter by ID.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. The filters.
    .EXAMPLE
        Get-HubSpotWebhookJournalFilter -SubscriptionId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('filterId')]
        [string]
        #The filter ID
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Subscription', ValueFromPipelineByPropertyName)]
        [string]
        #Returns the filters of this subscription
        $SubscriptionId
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "webhooks-journal/subscriptions/2026-09/filters/$Id"
        }else{
            Invoke-HubSpotRestMethod -Uri "webhooks-journal/subscriptions/2026-09/filters/subscription/$SubscriptionId"
        }
    }
}
