function New-HubSpotMarketingEvent {
    <#
    .SYNOPSIS
        Creates marketing events
    .DESCRIPTION
        Creates a marketing event, such as a webinar or conference, identified by its IDs in the external system that runs it.
        -Upsert updates the calling app's event with the same external IDs if there is one. Several events can be piped in with -InputObject, they are upserted in one batch call.
    .OUTPUTS
        PSCustomObject. The event, or the batch's results.
    .EXAMPLE
        New-HubSpotMarketingEvent -ExternalAccountId 'zoom-1' -ExternalEventId 'webinar-42' -Name 'Product tour' -Organizer 'Acme' -Type WEBINAR -Start (Get-Date).AddDays(7) -End (Get-Date).AddDays(7).AddHours(1)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The ID of the account in the external system
        $ExternalAccountId,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The event's ID in the external system
        $ExternalEventId,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The event's name
        $Name,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #Who organizes the event
        $Organizer,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The event's type, e.g WEBINAR or CONFERENCE
        $Type,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #When the event starts
        $Start,
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #When the event ends
        $End,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The event's description
        $Description,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The event's web page
        $Url,
        [Parameter(ParameterSetName = 'Single')]
        [hashtable]
        #Values of the event's custom properties
        $CustomProperties = @{},
        [Parameter(ParameterSetName = 'Single')]
        [switch]
        #Updates the app's event with these external IDs if it exists
        $Upsert,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole events, each with externalAccountId, externalEventId, eventName, eventOrganizer and customProperties
        $InputObject
    )

    begin {
        $Events = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Events.Add($_) }
            return
        }
        $Target = @{
            externalAccountId = $ExternalAccountId
            externalEventId   = $ExternalEventId
            eventName         = $Name
            eventOrganizer    = $Organizer
            customProperties  = @($CustomProperties.GetEnumerator() | ForEach-Object { @{ name = $_.Key; value = "$($_.Value)" } })
        }
        foreach($Field in @{ eventType = $Type; eventDescription = $Description; eventUrl = $Url }.GetEnumerator()){
            if($Field.Value){ $Target[$Field.Key] = $Field.Value }
        }
        if($Start){ $Target.startDateTime = $Start.ToUniversalTime().ToString('o') }
        if($End){ $Target.endDateTime = $End.ToUniversalTime().ToString('o') }
        $Events.Add($Target)
    }

    end {
        if(-not $Events.Count -or -not $PSCmdlet.ShouldProcess("$($Events.Count) marketing events", 'Create')){ return }
        $Base = 'marketing/marketing-events/2026-09/events'
        if($InputObject){
            (Invoke-HubSpotRestMethod -Uri "$Base/upsert" -Method Post -Body @{ inputs = $Events.ToArray() }).results
        }elseif($Upsert){
            Invoke-HubSpotRestMethod -Uri "$Base/$ExternalEventId" -Method Put -Body $Events[0]
        }else{
            Invoke-HubSpotRestMethod -Uri $Base -Method Post -Body $Events[0]
        }
    }
}
