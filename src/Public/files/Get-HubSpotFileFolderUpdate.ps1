function Get-HubSpotFileFolderUpdate {
    <#
    .SYNOPSIS
        Retrieves the status of a background folder update
    .DESCRIPTION
        Returns the status of a Set-HubSpotFileFolder -Async task, and once it is complete the folder.
    .OUTPUTS
        PSCustomObject. status, result (the folder), startedAt, completedAt and any errors.
    .EXAMPLE
        Set-HubSpotFileFolder -Id 537541106935 -Name images-2026 -Async | Get-HubSpotFileFolderUpdate
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The update task's ID
        $TaskId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "files/2026-09/folders/update/async/tasks/$TaskId/status"
    }
}
