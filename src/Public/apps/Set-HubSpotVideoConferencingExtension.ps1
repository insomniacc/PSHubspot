function Set-HubSpotVideoConferencingExtension {
    <#
    .SYNOPSIS
        Sets an app's video conferencing extension settings
    .DESCRIPTION
        Creates or replaces the webhook URLs HubSpot calls to create, update and delete an app's video meetings.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The settings.
    .EXAMPLE
        Set-HubSpotVideoConferencingExtension -AppId 123456 -CreateMeetingUrl 'https://video.example.com/meetings' -DeleteMeetingUrl 'https://video.example.com/meetings/delete'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/video-conferencing-extension/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The URL HubSpot calls to create a meeting
        $CreateMeetingUrl,
        [Parameter()]
        [string]
        #The URL HubSpot calls when a meeting changes
        $UpdateMeetingUrl,
        [Parameter()]
        [string]
        #The URL HubSpot calls when a meeting is deleted
        $DeleteMeetingUrl,
        [Parameter()]
        [string]
        #The URL HubSpot calls to check a user has an account
        $UserVerifyUrl,
        [Parameter()]
        [string]
        #The URL HubSpot calls to list a user's accounts
        $FetchAccountsUri
    )

    $Body = @{ createMeetingUrl = $CreateMeetingUrl }
    foreach($Name in 'UpdateMeetingUrl', 'DeleteMeetingUrl', 'UserVerifyUrl', 'FetchAccountsUri'){
        if($PSBoundParameters[$Name]){ $Body[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = $PSBoundParameters[$Name] }
    }
    if($PSCmdlet.ShouldProcess("app $AppId", 'Set video conferencing extension')){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/videoconferencing/2026-09/settings/$AppId" -Method Put -Body $Body -UseDeveloperApiKey
    }
}
