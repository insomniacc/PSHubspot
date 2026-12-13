function Add-HubSpotMarketingEventParticipant {
    <#
    .SYNOPSIS
        Records contacts registering for, attending or cancelling a marketing event
    .DESCRIPTION
        Records contacts' participation in a marketing event, by contact ID or by email. Piped contacts are sent in one call.
        By email, contacts that don't exist are created (-ContactProperties are used only for those); -ExistingContactsOnly uses HubSpot's older endpoint, which doesn't create contacts (events by external ID only).
        For attend, -Properties can hold joinedAt and leftAt.
    .OUTPUTS
        PSCustomObject. The recorded contacts.
    .EXAMPLE
        Get-HubSpotContact -Id 123 | Add-HubSpotMarketingEventParticipant -MarketingEventId 456 -State register
    .EXAMPLE
        Add-HubSpotMarketingEventParticipant -ExternalEventId 'webinar-42' -ExternalAccountId 'zoom-1' -State attend -Email 'jane@example.com' -ContactProperties @{ firstname = 'Jane' }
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
        [Parameter(Mandatory)]
        [ValidateSet('register', 'attend', 'cancel')]
        [string]
        #What the contacts did
        $State,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id', 'vid')]
        [long[]]
        #The contacts' IDs
        $ContactId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string[]]
        #The contacts' email addresses
        $Email,
        [Parameter()]
        [datetime]
        #When it happened, by default now
        $Time = (Get-Date),
        [Parameter()]
        [hashtable]
        #Participation properties, e.g joinedAt and leftAt for attend
        $Properties = @{},
        [Parameter()]
        [hashtable]
        #Properties for contacts created by email
        $ContactProperties = @{},
        [Parameter(ParameterSetName = 'External')]
        [switch]
        #Doesn't create contacts for unknown emails
        $ExistingContactsOnly
    )

    begin {
        $Inputs = [System.Collections.Generic.List[hashtable]]::new()
        $ByEmail = $false
        $When = [DateTimeOffset]::new($Time.ToUniversalTime()).ToUnixTimeMilliseconds()
    }

    process {
        if($Email -and $ContactId){ throw 'Give contacts either by ID or by email, not both' }
        if($Email){
            $ByEmail = $true
            $Email | ForEach-Object { $Inputs.Add(@{ email = $_; interactionDateTime = $When; properties = $Properties; contactProperties = $ContactProperties }) }
        }elseif($ContactId){
            $ContactId | ForEach-Object { $Inputs.Add(@{ vid = $_; interactionDateTime = $When; properties = $Properties }) }
        }
    }

    end {
        if(-not $Inputs.Count){ throw 'Give -ContactId or -Email' }
        if(@($Inputs | Where-Object { $_.ContainsKey('email') }).Count -notin 0, $Inputs.Count){ throw 'Give contacts either by ID or by email, not both' }
        $Base = 'marketing/marketing-events/2026-09'
        $Action = if($ByEmail){ 'email-create' }else{ 'create' }
        $Query = @{}
        if($MarketingEventId){
            $Uri = "$Base/$MarketingEventId/attendance/$State/$Action"
        }else{
            $Query.externalAccountId = $ExternalAccountId
            $Uri = if($ExistingContactsOnly){ "$Base/events/$ExternalEventId/$State/$(if($ByEmail){ 'email-upsert' }else{ 'upsert' })" }else{ "$Base/attendance/$ExternalEventId/$State/$Action" }
        }
        if($PSCmdlet.ShouldProcess("marketing event $MarketingEventId$ExternalEventId", "Record $($Inputs.Count) contacts as $State")){
            $Response = Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Query $Query -Body @{ inputs = $Inputs.ToArray() }
            if($Response){ $Response.results }
        }
    }
}
