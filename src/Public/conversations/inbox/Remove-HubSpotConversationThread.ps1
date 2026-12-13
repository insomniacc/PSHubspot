function Remove-HubSpotConversationThread {
    <#
    .SYNOPSIS
        Archives conversation threads
    .DESCRIPTION
        Archives threads, which Set-HubSpotConversationThread -Restore restores.
    .EXAMPLE
        Remove-HubSpotConversationThread -Id 7890
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('threadId')]
        [string[]]
        #The thread IDs
        $Id
    )

    process {
        foreach($ThreadId in $Id){
            if($PSCmdlet.ShouldProcess("thread $ThreadId", 'Archive')){
                Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/threads/$ThreadId" -Method Delete
            }
        }
    }
}
