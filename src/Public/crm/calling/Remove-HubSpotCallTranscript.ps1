function Remove-HubSpotCallTranscript {
    <#
    .SYNOPSIS
        Deletes a call transcript
    .DESCRIPTION
        Deletes a transcript uploaded with New-HubSpotCallTranscript. Needs an OAuth app.
    .EXAMPLE
        Remove-HubSpotCallTranscript -TranscriptId 456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/third-party-transcripts
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The transcript's ID
        $TranscriptId
    )

    process {
        if($PSCmdlet.ShouldProcess("transcript $TranscriptId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/extensions/calling/2026-09/transcripts/$TranscriptId" -Method Delete
        }
    }
}
