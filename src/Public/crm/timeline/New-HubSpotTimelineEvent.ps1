function New-HubSpotTimelineEvent {
    <#
    .SYNOPSIS
        Adds an app's event to a record's timeline
    .DESCRIPTION
        Sends an event of one of an app's timeline event types, shown on a record's timeline. The record is given by -ObjectId, or for contacts and companies by -Email, -Utk or -Domain.
        Several events can be piped in with -InputObject, they are sent in one batch call. Needs an OAuth app.
        Event types are defined in a developer project's app-events component, which HubSpot only approves for technology partners' Marketplace apps.
    .OUTPUTS
        PSCustomObject. The event, or the batch's results.
    .EXAMPLE
        New-HubSpotTimelineEvent -EventTypeName 'webinar_registration' -Email 'jane@example.com' -Properties @{ webinarName = 'Q3 update' }
    .EXAMPLE
        $Events = 1..3 | ForEach-Object { @{ eventTypeName = 'order_shipped'; id = "order-$_"; objectId = '123'; properties = @{ orderNumber = "$_" } } }
        $Events | New-HubSpotTimelineEvent
    .LINK
        https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The name of the app's event type
        $EventTypeName,
        [Parameter(ParameterSetName = 'Single')]
        [hashtable]
        #The event's property (token) values
        $Properties = @{},
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The ID of the record the event is about
        $ObjectId,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The fully qualified name of the record's object type, if not the event type's
        $ObjectType,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The email address of the contact the event is about
        $Email,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The usertoken (hubspotutk cookie) of the contact the event is about
        $Utk,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The domain of the company the event is about
        $Domain,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #A unique ID for the event, by default a new GUID
        $Id = [guid]::NewGuid().ToString(),
        [Parameter(ParameterSetName = 'Single')]
        [datetime]
        #When the event happened, by default now
        $Timestamp,
        [Parameter(ParameterSetName = 'Single')]
        [object]
        #Extra data shown in the event's details
        $ExtraData,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole events, each with eventTypeName, id, properties and the record (objectId, email, utk or domain)
        $InputObject
    )

    begin {
        $Events = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Events.Add($_) }
        }else{
            $Single = @{ eventTypeName = $EventTypeName; id = $Id; properties = $Properties }
            foreach($Name in 'ObjectId', 'Email', 'Utk', 'Domain', 'ExtraData'){
                if($PSBoundParameters.ContainsKey($Name)){ $Single[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = $PSBoundParameters[$Name] }
            }
            if($ObjectType){ $Single.objectTypeFullyQualifiedName = $ObjectType }
            if($Timestamp){ $Single.timestamp = $Timestamp.ToUniversalTime().ToString('o') }
            $Events.Add($Single)
        }
    }

    end {
        if(-not $Events.Count -or -not $PSCmdlet.ShouldProcess("$($Events.Count) timeline events", 'Send')){ return }
        if($Events.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri 'integrators/timeline/2026-09/events' -Method Post -Body $Events[0]
        }else{
            (Invoke-HubSpotRestMethod -Uri 'integrators/timeline/2026-09/events/batch' -Method Post -Body @{ inputs = $Events.ToArray() }).results
        }
    }
}
