function New-HubSpotWebhookSnapshot {
    <#
    .SYNOPSIS
        Adds snapshots of CRM records to an app's webhooks journal
    .DESCRIPTION
        Requests a point in time snapshot of records' properties, which is written to the journal. Follow its progress with Get-HubSpotWebhookJournalStatus.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. One response per record, with its snapshotStatusId.
    .EXAMPLE
        New-HubSpotWebhookSnapshot -PortalId 123456 -ObjectTypeId 0-1 -ObjectId 101, 102 -Properties email, lifecyclestage
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/snapshots/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The HubSpot account the records are in
        $PortalId,
        [Parameter(Mandatory)]
        [string]
        #The records' object type ID, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The record IDs
        $ObjectId,
        [Parameter(Mandatory)]
        [string[]]
        #The properties to capture
        $Properties
    )

    begin {
        $Requests = [System.Collections.Generic.List[hashtable]]::new()
    }
    process {
        foreach($Record in $ObjectId){ $Requests.Add(@{ portalId = $PortalId; objectTypeId = $ObjectTypeId; objectId = $Record; properties = @($Properties) }) }
    }
    end {
        if($Requests.Count -and $PSCmdlet.ShouldProcess("$($Requests.Count) $ObjectTypeId records", 'Snapshot')){
            (Invoke-HubSpotRestMethod -Uri 'webhooks-journal/snapshots/2026-09/crm' -Method Post -Body @{ snapshotRequests = $Requests.ToArray() }).snapshotResponses
        }
    }
}
