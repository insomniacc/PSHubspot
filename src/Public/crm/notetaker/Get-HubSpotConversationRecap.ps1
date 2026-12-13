function Get-HubSpotConversationRecap {
    <#
    .SYNOPSIS
        Retrieves the notetaker's recap of a meeting or call
    .DESCRIPTION
        Returns the summary HubSpot's notetaker made of a recorded conversation. Needs an OAuth app and an account with the notetaker.
    .OUTPUTS
        PSCustomObject. The recap.
    .EXAMPLE
        Get-HubSpotConversationRecap -ObjectTypeId 0-47 -ObjectId 123
        Returns the recap of a meeting
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/meetings/notetaker/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID of the engagement, e.g 0-47 for meetings or 0-48 for calls
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The engagement's ID
        $ObjectId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "notetaker/2026-09/conversation/recap/$ObjectTypeId/$ObjectId"
    }
}
