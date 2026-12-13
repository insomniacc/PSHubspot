function Get-HubSpotWebhookJournal {
    <#
    .SYNOPSIS
        Retrieves entries of an app's webhooks journal
    .DESCRIPTION
        Returns the latest (by default) or earliest journal entry, the entries after an offset, or entries by offset. -Count returns up to 100 entries at once.
        Each entry has a url to download its events from (it expires) and the currentOffset to read on from. The journal keeps the past 3 days.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. url, expiresAt and currentOffset.
    .EXAMPLE
        $Entry = Get-HubSpotWebhookJournal -Earliest
        (Invoke-RestMethod $Entry.url).journalEvents
    .EXAMPLE
        Get-HubSpotWebhookJournal -After $Offset -Count 100 | ForEach-Object { (Invoke-RestMethod $_.url).journalEvents }
        Reads on from a stored offset
    .EXAMPLE
        Get-HubSpotWebhookJournal -PortalId 123456 -Hublet eu1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Latest')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Earliest')]
        [switch]
        #Returns the earliest entries instead of the latest
        $Earliest,
        [Parameter(Mandatory, ParameterSetName = 'After')]
        [string]
        #Returns the entries after this offset, e.g a stored currentOffset
        $After,
        [Parameter(Mandatory, ParameterSetName = 'Offset')]
        [string[]]
        #Returns the entries at these offsets
        $Offset,
        [Parameter(ParameterSetName = 'Latest')]
        [Parameter(ParameterSetName = 'Earliest')]
        [Parameter(ParameterSetName = 'After')]
        [ValidateRange(1, 100)]
        [int]
        #Returns this many entries
        $Count,
        [Parameter()]
        [string]
        #Only the events of this HubSpot account
        $PortalId,
        [Parameter()]
        [ValidateSet('na1', 'na2', 'na3', 'eu1', 'ap1')]
        [string]
        #Uses the local journal of this data center, with only the events of accounts hosted there
        $Hublet
    )

    $Root = if($Hublet){ "https://api-$Hublet.hubapi.com/webhooks-journal/journal-local/2026-09" }else{ 'webhooks-journal/journal/2026-09' }
    $Query = @{ installPortalId = $PortalId }
    if($Offset){
        return (Invoke-HubSpotRestMethod -Uri "$Root/batch/read" -Method Post -Query $Query -Body @{ inputs = @($Offset) }).results
    }
    $Which = if($Earliest){ 'earliest' }else{ 'latest' }
    $Uri = if($After){
        if($Count){ "$Root/batch/$After/next/$Count" }else{ "$Root/offset/$After/next" }
    }else{
        if($Count){ "$Root/batch/$Which/$Count" }else{ "$Root/$Which" }
    }
    $Response = Invoke-HubSpotRestMethod -Uri $Uri -Query $Query
    if($Count){ $Response.results }else{ $Response }
}
