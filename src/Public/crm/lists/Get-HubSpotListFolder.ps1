function Get-HubSpotListFolder {
    <#
    .SYNOPSIS
        Retrieves list folders
    .DESCRIPTION
        Returns a folder with its lists (childLists) and subfolders (childNodes), by default the root folder with every folder below it.
    .OUTPUTS
        PSCustomObject. The folder.
    .EXAMPLE
        (Get-HubSpotListFolder).childNodes | Select-Object id, name
    .EXAMPLE
        Get-HubSpotListFolder -FolderId 3
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The folder's ID, by default the root folder (0)
        $FolderId
    )

    process {
        $Query = @{}
        if($FolderId){ $Query.folderId = $FolderId }
        (Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/folders' -Query $Query).folder
    }
}
