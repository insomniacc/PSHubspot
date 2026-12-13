function Remove-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Deletes marketing events
    .DESCRIPTION
        Deletes marketing events by ID (piped events are deleted in one batch call), or the calling app's event by its external IDs.
        With -AppId, several events of that app are deleted by external ID in one batch call.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotMarketingEvent | Where-Object eventName -like 'Test*' | Remove-HubSpotMarketingEvent
    .EXAMPLE
        Remove-HubSpotMarketingEvent -ExternalEventId 'webinar-41', 'webinar-42' -ExternalAccountId 'zoom-1' -AppId 1234
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Id')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('objectId')]
        [string[]]
        #The events' IDs (objectId)
        $MarketingEventId,
        [Parameter(Mandatory, ParameterSetName = 'External')]
        [string[]]
        #The events' IDs in the external system (several need -AppId)
        $ExternalEventId,
        [Parameter(Mandatory, ParameterSetName = 'External')]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(ParameterSetName = 'External')]
        [long]
        #The ID of the app that created the events, to delete them in one batch call
        $AppId
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        @($MarketingEventId) + @($ExternalEventId) | Where-Object { $_ -and $PSCmdlet.ShouldProcess("marketing event $_", 'Delete') } | ForEach-Object { $Ids.Add($_) }
    }

    end {
        $Base = 'marketing/marketing-events/2026-09'
        if(-not $Ids.Count){ return }
        if($MarketingEventId){
            if($Ids.Count -eq 1){
                $null = Invoke-HubSpotRestMethod -Uri "$Base/$($Ids[0])" -Method Delete
            }else{
                $null = Invoke-HubSpotRestMethod -Uri "$Base/batch/archive" -Method Post -Body @{ inputs = @($Ids | ForEach-Object { @{ objectId = $_ } }) }
            }
        }elseif($AppId){
            $Inputs = @($Ids | ForEach-Object { @{ appId = $AppId; externalAccountId = $ExternalAccountId; externalEventId = $_ } })
            $null = Invoke-HubSpotRestMethod -Uri "$Base/events/delete" -Method Post -Body @{ inputs = $Inputs }
        }else{
            foreach($Id in $Ids){
                $null = Invoke-HubSpotRestMethod -Uri "$Base/events/$Id" -Method Delete -Query @{ externalAccountId = $ExternalAccountId }
            }
        }
    }
}
