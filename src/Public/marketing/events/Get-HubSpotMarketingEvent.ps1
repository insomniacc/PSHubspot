function Get-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Retrieves marketing events
    .DESCRIPTION
        Returns the account's marketing events, or one event by its ID (objectId) or by the external IDs it was created with.
        -ExternalEventId alone finds the events of any app with that external ID; add -AppOnly for only the calling app's events.
        Events are found by external ID a few minutes after they are created.
    .OUTPUTS
        PSCustomObject. Marketing events, or with -ExternalEventId alone their identifiers.
    .EXAMPLE
        Get-HubSpotMarketingEvent
    .EXAMPLE
        Get-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-account-1'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('objectId')]
        [string]
        #The event's ID (objectId)
        $MarketingEventId,
        [Parameter(Mandatory, ParameterSetName = 'External', ValueFromPipelineByPropertyName)]
        [Parameter(Mandatory, ParameterSetName = 'Find')]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ParameterSetName = 'External', ValueFromPipelineByPropertyName)]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(ParameterSetName = 'Find')]
        [switch]
        #Only finds events of the calling app
        $AppOnly,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of events to return
        $Limit = 0
    )

    process {
        $Base = 'marketing/marketing-events/2026-09'
        switch($PSCmdlet.ParameterSetName){
            'Id' { Invoke-HubSpotRestMethod -Uri "$Base/$MarketingEventId" }
            'External' { Invoke-HubSpotRestMethod -Uri "$Base/events/$ExternalEventId" -Query @{ externalAccountId = $ExternalAccountId } }
            'Find' {
                if($AppOnly){
                    (Invoke-HubSpotRestMethod -Uri "$Base/events/search" -Query @{ q = $ExternalEventId }).results
                }else{
                    (Invoke-HubSpotRestMethod -Uri "$Base/$([uri]::EscapeDataString($ExternalEventId))/identifiers").results
                }
            }
            'List' { Invoke-HubSpotRestMethod -Uri $Base -Query @{ limit = 100 } -Paginate -Limit $Limit }
        }
    }
}
