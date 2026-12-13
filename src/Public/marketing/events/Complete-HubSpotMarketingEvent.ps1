function Complete-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Marks a marketing event as completed
    .DESCRIPTION
        Marks the calling app's marketing event as completed, with when it actually started and ended.
    .OUTPUTS
        PSCustomObject. The event.
    .EXAMPLE
        Complete-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1' -Start $Started -End $Ended
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(Mandatory)]
        [datetime]
        #When the event started
        $Start,
        [Parameter(Mandatory)]
        [datetime]
        #When the event ended
        $End
    )

    process {
        $Body = @{ startDateTime = $Start.ToUniversalTime().ToString('o'); endDateTime = $End.ToUniversalTime().ToString('o') }
        if($PSCmdlet.ShouldProcess("marketing event $ExternalEventId", 'Complete')){
            Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/events/$ExternalEventId/complete" -Method Post -Query @{ externalAccountId = $ExternalAccountId } -Body $Body
        }
    }
}
