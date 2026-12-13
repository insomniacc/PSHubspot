function Save-HubSpotFile {
    <#
    .SYNOPSIS
        Downloads a file from the file manager
    .DESCRIPTION
        Saves a file's content to a local file, including private files.
    .EXAMPLE
        Save-HubSpotFile -Id 537536055520 -OutFile ./logo.png
    .EXAMPLE
        Get-HubSpotFile -FolderId 537541106935 | ForEach-Object { Save-HubSpotFile -Id $_.id -OutFile "./backup/$($_.name).$($_.extension)" }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The file ID
        $Id,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The local path to save the file to
        $OutFile
    )

    process {
        Invoke-HubSpotWebRequest -Uri "files/2026-09/files/$Id/download" -OutFile $OutFile
    }
}
