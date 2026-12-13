function Get-HubSpotCallTranscript {
    <#
    .SYNOPSIS
        Retrieves a call transcript
    .DESCRIPTION
        Returns a transcript uploaded with New-HubSpotCallTranscript. Needs an OAuth app.
    .OUTPUTS
        PSCustomObject. The transcript and its utterances.
    .EXAMPLE
        Get-HubSpotCallTranscript -TranscriptId 456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/third-party-transcripts
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The transcript's ID
        $TranscriptId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "crm/extensions/calling/2026-09/transcripts/$TranscriptId"
    }
}
