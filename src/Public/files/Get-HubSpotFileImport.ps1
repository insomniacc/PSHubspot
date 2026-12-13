function Get-HubSpotFileImport {
    <#
    .SYNOPSIS
        Retrieves the status of a file import from a URL
    .DESCRIPTION
        Returns the status of an Import-HubSpotFile task, and once it is complete the new file.
    .OUTPUTS
        PSCustomObject. status, result (the file), startedAt, completedAt and any errors.
    .EXAMPLE
        Import-HubSpotFile -Url 'https://www.example.com/logo.png' -FolderPath /images | Get-HubSpotFileImport
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The import task's ID
        $TaskId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "files/2026-09/files/import-from-url/async/tasks/$TaskId/status"
    }
}
