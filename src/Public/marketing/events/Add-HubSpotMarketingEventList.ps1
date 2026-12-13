function Add-HubSpotMarketingEventList {
    <#
    .SYNOPSIS
        Associates a list with a marketing event
    .DESCRIPTION
        Associates a list with a marketing event, by the event's ID or external IDs.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotList -Name 'Webinar invitees' | Add-HubSpotMarketingEventList -MarketingEventId 456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Id')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id')]
        [string]
        #The event's ID (objectId)
        $MarketingEventId,
        [Parameter(Mandatory, ParameterSetName = 'External')]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ParameterSetName = 'External')]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId
    )

    process {
        $Target = if($MarketingEventId){ $MarketingEventId }else{ "$ExternalAccountId/$ExternalEventId" }
        if($PSCmdlet.ShouldProcess("marketing event $Target", "Associate list $ListId")){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/associations/$Target/lists/$ListId" -Method Put
        }
    }
}
