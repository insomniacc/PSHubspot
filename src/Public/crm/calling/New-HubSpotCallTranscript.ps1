function New-HubSpotCallTranscript {
    <#
    .SYNOPSIS
        Adds a transcript to a call
    .DESCRIPTION
        Uploads a call's transcript, as utterances: who spoke (speaker id, name, email), what they said and when (milliseconds from the start of the call).
        Used by calling apps; needs an OAuth app. The call must belong to the app: its hs_call_app_id is the app's ID and its hs_call_source is INTEGRATIONS_PLATFORM.
    .OUTPUTS
        PSCustomObject. The transcript's ID.
    .EXAMPLE
        $Utterances = @{ speaker = @{ id = '1'; name = 'Jane' }; text = 'Hello'; startTimeMillis = 0; endTimeMillis = 900 },
            @{ speaker = @{ id = '2'; name = 'Sam' }; text = 'Hi Jane'; startTimeMillis = 1000; endTimeMillis = 1800 }
        New-HubSpotCallTranscript -CallId 123 -Utterances $Utterances
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/third-party-transcripts
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long]
        #The call engagement's ID
        $CallId,
        [Parameter(Mandatory)]
        [hashtable[]]
        #The utterances, each with speaker, text, startTimeMillis, endTimeMillis and optionally languageCode
        $Utterances
    )

    process {
        if($PSCmdlet.ShouldProcess("call $CallId", 'Add transcript')){
            Invoke-HubSpotRestMethod -Uri 'crm/extensions/calling/2026-09/transcripts' -Method Post -Body @{ engagementId = $CallId; transcriptCreateUtterances = @($Utterances) }
        }
    }
}
