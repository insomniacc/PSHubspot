function Set-HubSpotMediaBridgeEventVisibility {
    <#
    .SYNOPSIS
        Sets where a media bridge app's events are shown
    .DESCRIPTION
        Shows or hides an event type of the app in timelines, reporting and workflows. Only the given settings change.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The changed settings.
    .EXAMPLE
        Set-HubSpotMediaBridgeEventVisibility -AppId 123456 -EventType ATTENTION_SPAN -ShowInTimeline $false
    .EXAMPLE
        Set-HubSpotMediaBridgeEventVisibility -AppId 123456 -EventType ALL -ShowInWorkflows $true
    .LINK
        https://developers.hubspot.com/docs/api-reference/legacy/cms/media-bridge/integrator-settings/update-event-visibility
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateSet('ALL', 'ATTENTION_SPAN', 'MEDIA_PLAYS', 'MEDIA_PLAYS_PERCENT')]
        [string]
        #The event type to change
        $EventType,
        [Parameter()]
        [bool]
        #Shows the events on record timelines
        $ShowInTimeline,
        [Parameter()]
        [bool]
        #Makes the events available to reports
        $ShowInReporting,
        [Parameter()]
        [bool]
        #Makes the events available to workflows
        $ShowInWorkflows
    )

    process {
        $Body = @{ eventType = $EventType; updatedAt = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds() }
        foreach($Name in 'ShowInTimeline', 'ShowInReporting', 'ShowInWorkflows'){
            if($PSBoundParameters.ContainsKey($Name)){ $Body['s' + $Name.Substring(1)] = $PSBoundParameters[$Name] }
        }
        if($PSCmdlet.ShouldProcess("media bridge app $AppId $EventType events", 'Update visibility')){
            Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/event-visibility" -Method Patch -Body $Body -UseDeveloperApiKey
        }
    }
}
