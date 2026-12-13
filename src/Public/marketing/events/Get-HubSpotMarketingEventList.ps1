function Get-HubSpotMarketingEventList {
    <#
    .SYNOPSIS
        Retrieves the lists associated with a marketing event
    .DESCRIPTION
        Returns the lists associated with a marketing event, by its ID or external IDs.
    .OUTPUTS
        PSCustomObject. Lists.
    .EXAMPLE
        Get-HubSpotMarketingEventList -MarketingEventId 456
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
        $ExternalAccountId
    )

    process {
        $Target = if($MarketingEventId){ $MarketingEventId }else{ "$ExternalAccountId/$ExternalEventId" }
        (Invoke-HubSpotRestMethod -Uri "marketing/marketing-events/2026-09/associations/$Target/lists").results
    }
}
