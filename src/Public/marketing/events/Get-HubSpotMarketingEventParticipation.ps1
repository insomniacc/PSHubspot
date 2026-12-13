function Get-HubSpotMarketingEventParticipation {
    <#
    .SYNOPSIS
        Retrieves marketing event participation
    .DESCRIPTION
        Returns an event's participation counts (registered, attended, cancelled, no shows), or with -Breakdown each contact's participation,
        optionally for one contact (-Contact) or state. -ContactId alone returns a contact's participation in all events. Counts are updated shortly after participation is recorded.
    .OUTPUTS
        PSCustomObject. The counts, or participations with their contact and event.
    .EXAMPLE
        Get-HubSpotMarketingEventParticipation -MarketingEventId 456
    .EXAMPLE
        Get-HubSpotMarketingEventParticipation -ContactId 'jane@example.com' -State ATTENDED
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Id')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('objectId')]
        [string]
        #The event's ID (objectId)
        $MarketingEventId,
        [Parameter(Mandatory, ParameterSetName = 'External', ValueFromPipelineByPropertyName)]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ParameterSetName = 'External', ValueFromPipelineByPropertyName)]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(Mandatory, ParameterSetName = 'Contact')]
        [string]
        #A contact's ID or email, returns its participation in all events
        $ContactId,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [switch]
        #Returns each contact's participation instead of the counts
        $Breakdown,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #With -Breakdown, only this contact (ID or email)
        $Contact,
        [Parameter()]
        [ValidateSet('REGISTERED', 'ATTENDED', 'CANCELLED', 'NO_SHOW')]
        [string]
        #Only participations in this state
        $State
    )

    process {
        $Base = 'marketing/marketing-events/2026-09/participations'
        $Query = @{ limit = 100; state = $State; contactIdentifier = $Contact }
        if($ContactId){
            return Invoke-HubSpotRestMethod -Uri "$Base/contacts/$([uri]::EscapeDataString($ContactId))/breakdown" -Query $Query -Paginate
        }
        $Uri = if($MarketingEventId){ "$Base/$MarketingEventId" }else{ "$Base/$ExternalAccountId/$ExternalEventId" }
        if($Breakdown){
            Invoke-HubSpotRestMethod -Uri "$Uri/breakdown" -Query $Query -Paginate
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri
        }
    }
}
