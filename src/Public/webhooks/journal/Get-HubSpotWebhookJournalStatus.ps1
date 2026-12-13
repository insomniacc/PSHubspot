function Get-HubSpotWebhookJournalStatus {
    <#
    .SYNOPSIS
        Retrieves the status of a webhooks journal snapshot
    .DESCRIPTION
        Returns the status of a snapshot requested with New-HubSpotWebhookSnapshot. HubSpot returns 404 until the status is available.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. id, status (PENDING, IN_PROGRESS, SUCCESS, FAILED or EXPIRED), errorCode, message, initiatedAt and completedAt.
    .EXAMPLE
        New-HubSpotWebhookSnapshot -PortalId 123456 -ObjectTypeId 0-1 -ObjectId 101 -Properties email | Get-HubSpotWebhookJournalStatus
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('snapshotStatusId')]
        [string]
        #The snapshot's status ID
        $StatusId,
        [Parameter()]
        [ValidateSet('na1', 'na2', 'na3', 'eu1', 'ap1')]
        [string]
        #Uses the local journal of this data center, with only the events of accounts hosted there
        $Hublet
    )

    process {
        $Root = if($Hublet){ "https://api-$Hublet.hubapi.com/webhooks-journal/journal-local/2026-09" }else{ 'webhooks-journal/journal/2026-09' }
        Invoke-HubSpotRestMethod -Uri "$Root/status/$StatusId"
    }
}
