function Publish-HubSpotCallRecording {
    <#
    .SYNOPSIS
        Tells HubSpot a call's recording is ready
    .DESCRIPTION
        Marks a call's recording as ready, so HubSpot fetches it from the app's recording URL (see Set-HubSpotCallingExtension -Type Recording) and transcribes it.
        Needs an OAuth app. The call needs hs_call_external_id set (and belongs to the app, see New-HubSpotCallTranscript).
    .EXAMPLE
        Publish-HubSpotCallRecording -CallId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/recordings-and-transcriptions
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [long]
        #The call engagement's ID
        $CallId
    )

    process {
        if($PSCmdlet.ShouldProcess("call $CallId", 'Mark recording ready')){
            Invoke-HubSpotRestMethod -Uri 'crm/extensions/calling/2026-09/recordings/ready' -Method Post -Body @{ engagementId = $CallId }
        }
    }
}
