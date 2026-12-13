function Send-HubSpotEvent {
    <#
    .SYNOPSIS
        Sends custom event occurrences
    .DESCRIPTION
        Records custom events against records, given by ID, email address or tracking cookie (utk). Piped events are sent in batches of 500.
    .EXAMPLE
        Send-HubSpotEvent -EventName pe123456_signed_up -Email jane@example.com -Properties @{ plan = 'pro' }
    .EXAMPLE
        Import-Csv ./signups.csv | ForEach-Object { [PSCustomObject]@{ EventName = 'pe123456_signed_up'; ObjectId = $_.ContactId; OccurredAt = [datetime]$_.Date; Properties = @{ plan = $_.Plan } } } | Send-HubSpotEvent
        Sends a file of past events in batches
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/send-event-data/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The event's fullyQualifiedName, e.g pe123456_signed_up
        $EventName,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The ID of the record the event happened to
        $ObjectId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The email address of the contact the event happened to
        $Email,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The HubSpot tracking cookie (hubspotutk) of the visitor the event happened to
        $Utk,
        [Parameter(ValueFromPipelineByPropertyName)]
        [hashtable]
        #The event's property values
        $Properties = @{},
        [Parameter(ValueFromPipelineByPropertyName)]
        [datetime]
        #When the event happened, by default now
        $OccurredAt,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #A unique ID, so the same event is not recorded twice
        $Uuid
    )

    begin {
        $Events = [System.Collections.Generic.List[hashtable]]::new()
    }
    process {
        $Occurrence = @{ eventName = $EventName; properties = $Properties }
        if($ObjectId){ $Occurrence.objectId = $ObjectId }
        if($Email){ $Occurrence.email = $Email }
        if($Utk){ $Occurrence.utk = $Utk }
        if($Uuid){ $Occurrence.uuid = $Uuid }
        if($OccurredAt){ $Occurrence.occurredAt = $OccurredAt.ToUniversalTime().ToString('o') }
        if($PSCmdlet.ShouldProcess("$EventName for $ObjectId$Email$Utk", 'Send event')){ $Events.Add($Occurrence) }
    }
    end {
        if($Events.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri 'events/2026-09/send' -Method Post -Body $Events[0]
        }
        for($Index = 0; $Events.Count -gt 1 -and $Index -lt $Events.Count; $Index += 500){
            Invoke-HubSpotRestMethod -Uri 'events/2026-09/send/batch' -Method Post -Body @{ inputs = $Events.GetRange($Index, [Math]::Min(500, $Events.Count - $Index)).ToArray() }
        }
    }
}
