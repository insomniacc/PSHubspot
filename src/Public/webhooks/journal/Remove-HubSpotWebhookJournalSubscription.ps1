function Remove-HubSpotWebhookJournalSubscription {
    <#
    .SYNOPSIS
        Deletes subscriptions of an app's webhooks journal
    .DESCRIPTION
        Deletes a journal subscription, or all the subscriptions of an account with -PortalId.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .EXAMPLE
        Remove-HubSpotWebhookJournalSubscription -Id 123
    .EXAMPLE
        Remove-HubSpotWebhookJournalSubscription -PortalId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string]
        #The subscription ID
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'PortalId')]
        [string]
        #Deletes all the subscriptions of this HubSpot account
        $PortalId
    )

    process {
        $Uri, $Target = if($Id){ "webhooks-journal/subscriptions/2026-09/$Id", "journal subscription $Id" }else{ "webhooks-journal/subscriptions/2026-09/portals/$PortalId", "journal subscriptions of account $PortalId" }
        if($PSCmdlet.ShouldProcess($Target, 'Delete')){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Delete
        }
    }
}
