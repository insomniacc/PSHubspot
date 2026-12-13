function Send-HubSpotMediaBridgeEvent {
    <#
    .SYNOPSIS
        Records a contact's interaction with a media bridge app's media
    .DESCRIPTION
        Records that media was played (-State), how much of it was played (-PlayedPercent), or an attention span (-RawData).
        Identify the contact and media with -Properties, e.g contactId or contactUtk, and mediaBridgeId or externalId.
        The media is a record of the app's media object type, created with the app's OAuth token, e.g New-HubSpotObject -ObjectType 1-123456 -Properties @{ hs_title = 'Demo'; hs_oembed_url = 'https://example.com/oembed?url=demo' } (the type ID comes from Get-HubSpotMediaBridgeObjectDefinition).
        Uses the access token (HubSpot documents these endpoints for OAuth apps).
    .OUTPUTS
        PSCustomObject. The recorded event.
    .EXAMPLE
        Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -State STARTED -Properties @{ contactId = 101; mediaBridgeId = 2001 }
    .EXAMPLE
        Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -PlayedPercent 50 -Properties @{ contactId = 101; mediaBridgeId = 2001 }
    .EXAMPLE
        Send-HubSpotMediaBridgeEvent -MediaType VIDEO -SessionId $Session -RawData $PlayerData -Properties @{ contactId = 101; mediaBridgeId = 2001 }
        Records an attention span from the player's raw data
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/media-played-percent
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/events/attention-span
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [ValidateSet('VIDEO', 'AUDIO', 'DOCUMENT', 'IMAGE', 'OTHER')]
        [string]
        #The media type
        $MediaType,
        [Parameter(Mandatory)]
        [string]
        #Identifies the viewing session, the same for every event of one play
        $SessionId,
        [Parameter(Mandatory, ParameterSetName = 'Played')]
        [ValidateSet('STARTED', 'VIEWED')]
        [string]
        #Records that the media was started or viewed
        $State,
        [Parameter(Mandatory, ParameterSetName = 'Percent')]
        [ValidateRange(0, 100)]
        [int]
        #Records the percentage of the media played
        $PlayedPercent,
        [Parameter(Mandatory, ParameterSetName = 'AttentionSpan')]
        [hashtable]
        #Records an attention span from this raw data
        $RawData,
        [Parameter()]
        [datetime]
        #When it happened, by default now
        $OccurredAt = (Get-Date),
        [Parameter()]
        [hashtable]
        #Other fields of the event, e.g @{ contactId = 101; mediaBridgeId = 2001; pageUrl = 'https://www.example.com/video' }
        $Properties
    )

    $Body = @{ mediaType = $MediaType; sessionId = $SessionId; occurredTimestamp = ([DateTimeOffset]$OccurredAt).ToUnixTimeMilliseconds() }
    if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
    $Path = switch($PSCmdlet.ParameterSetName){
        'Played' { $Body.state = $State; 'media-played' }
        'Percent' { $Body.playedPercent = $PlayedPercent; 'media-played-percent' }
        'AttentionSpan' { $Body.rawDataMap = $RawData; 'attention-span' }
    }
    if($PSCmdlet.ShouldProcess("$MediaType session $SessionId", "Record $Path event")){
        Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/events/$Path" -Method Post -Body $Body
    }
}
