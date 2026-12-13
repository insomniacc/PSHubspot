function Stop-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Marks a marketing event as cancelled
    .DESCRIPTION
        Marks the calling app's marketing event as cancelled. Set-HubSpotMarketingEvent -Cancelled does the same for events by ID.
    .OUTPUTS
        PSCustomObject. The event.
    .EXAMPLE
        Stop-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing event $ExternalEventId", 'Cancel')){
            Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/events/$ExternalEventId/cancel" -Method Post -Query @{ externalAccountId = $ExternalAccountId }
        }
    }
}
