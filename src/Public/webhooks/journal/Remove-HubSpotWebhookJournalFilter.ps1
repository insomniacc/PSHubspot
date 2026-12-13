function Remove-HubSpotWebhookJournalFilter {
    <#
    .SYNOPSIS
        Deletes a filter of a webhooks journal subscription
    .DESCRIPTION
        Deletes a journal subscription filter.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .EXAMPLE
        Remove-HubSpotWebhookJournalFilter -Id 456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('filterId')]
        [string]
        #The filter ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("journal filter $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "webhooks-journal/subscriptions/2026-09/filters/$Id" -Method Delete
        }
    }
}
