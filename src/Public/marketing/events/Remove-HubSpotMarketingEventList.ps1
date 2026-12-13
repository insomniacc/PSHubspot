function Remove-HubSpotMarketingEventList {
    <#
    .SYNOPSIS
        Removes a list's association with a marketing event
    .DESCRIPTION
        Removes the association between a list and a marketing event. The list itself is kept.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotMarketingEventList -MarketingEventId 456 -ListId 12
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
        if($PSCmdlet.ShouldProcess("marketing event $Target", "Remove list $ListId")){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/associations/$Target/lists/$ListId" -Method Delete
        }
    }
}
