function New-HubSpotWebhookJournalFilter {
    <#
    .SYNOPSIS
        Adds a filter to a webhooks journal subscription
    .DESCRIPTION
        Limits a journal subscription to the records matching all the conditions. Conditions compare a CRM property, e.g @{ filterType = 'CRM_OBJECT_PROPERTY'; property = 'lifecyclestage'; operator = 'EQ'; value = 'customer' }.
        Operators: EQ, N_EQ, LT, LTE, GT, GTE, CONTAINS, STARTS_WITH, ENDS_WITH, IN and NOT_IN (with values), IS_EMPTY and IS_NOT_EMPTY.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. The new filter, including its id.
    .EXAMPLE
        New-HubSpotWebhookJournalFilter -SubscriptionId 123 -Conditions @{ filterType = 'CRM_OBJECT_PROPERTY'; property = 'lifecyclestage'; operator = 'IN'; values = @('lead', 'customer') }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The subscription ID
        $SubscriptionId,
        [Parameter(Mandatory)]
        [object[]]
        #The conditions, all of which must match
        $Conditions
    )

    process {
        if($PSCmdlet.ShouldProcess("journal subscription $SubscriptionId", 'Add filter')){
            Invoke-HubSpotRestMethod -Uri 'webhooks-journal/subscriptions/2026-09/filters' -Method Post -Body @{ subscriptionId = $SubscriptionId; filter = @{ conditions = @($Conditions) } }
        }
    }
}
