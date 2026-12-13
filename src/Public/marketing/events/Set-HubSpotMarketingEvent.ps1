function Set-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Updates marketing events
    .DESCRIPTION
        Updates a marketing event, by its ID or by its external IDs (only events of the calling app).
        Several events can be piped in with -InputObject (each with objectId), they are updated in one batch call.
    .OUTPUTS
        PSCustomObject. The event, or the batch's results.
    .EXAMPLE
        Set-HubSpotMarketingEvent -MarketingEventId 123 -Description 'Now with live Q&A'
    .EXAMPLE
        Set-HubSpotMarketingEvent -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1' -Start (Get-Date).AddDays(8) -End (Get-Date).AddDays(8).AddHours(1)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Id')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id')]
        [Alias('objectId')]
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
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #The event's name
        $Name,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #Who organizes the event
        $Organizer,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #The event's type
        $Type,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [datetime]
        #When the event starts
        $Start,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [datetime]
        #When the event ends
        $End,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #The event's description
        $Description,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [string]
        #The event's web page
        $Url,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [Nullable[bool]]
        #Whether the event is cancelled
        $Cancelled,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'External')]
        [hashtable]
        #Values of the event's custom properties
        $CustomProperties = @{},
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole updates, each with objectId and customProperties
        $InputObject
    )

    begin {
        $Updates = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){ $InputObject | ForEach-Object { $Updates.Add($_) } }
    }

    end {
        $Base = 'marketing/marketing-events/2026-09'
        if($InputObject){
            if($Updates.Count -and $PSCmdlet.ShouldProcess("$($Updates.Count) marketing events", 'Update')){
                (Invoke-HubSpotRestMethod -Uri "$Base/batch/update" -Method Post -Body @{ inputs = $Updates.ToArray() }).results
            }
            return
        }
        $Body = @{ customProperties = @($CustomProperties.GetEnumerator() | ForEach-Object { @{ name = $_.Key; value = "$($_.Value)" } }) }
        foreach($Field in @{ eventName = $Name; eventOrganizer = $Organizer; eventType = $Type; eventDescription = $Description; eventUrl = $Url }.GetEnumerator()){
            if($Field.Value){ $Body[$Field.Key] = $Field.Value }
        }
        if($Start){ $Body.startDateTime = $Start.ToUniversalTime().ToString('o') }
        if($End){ $Body.endDateTime = $End.ToUniversalTime().ToString('o') }
        if($null -ne $Cancelled){ $Body.eventCancelled = $Cancelled }
        if($MarketingEventId){
            if($PSCmdlet.ShouldProcess("marketing event $MarketingEventId", 'Update')){
                Invoke-HubSpotRestMethod -Uri "$Base/$MarketingEventId" -Method Patch -Body $Body
            }
        }elseif($PSCmdlet.ShouldProcess("marketing event $ExternalEventId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "$Base/events/$ExternalEventId" -Method Patch -Query @{ externalAccountId = $ExternalAccountId } -Body $Body
        }
    }
}
