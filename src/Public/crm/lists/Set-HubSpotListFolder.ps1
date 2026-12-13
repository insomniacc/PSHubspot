function Set-HubSpotListFolder {
    <#
    .SYNOPSIS
        Renames or moves a list folder
    .DESCRIPTION
        Renames a folder, or moves it into another folder (0 is the root folder). Use Set-HubSpotList -FolderId to move a list.
    .OUTPUTS
        PSCustomObject. The updated folder.
    .EXAMPLE
        Set-HubSpotListFolder -FolderId 3 -Name 'Events 2026' -ParentFolderId 0
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The folder's ID
        $FolderId,
        [Parameter()]
        [string]
        #The folder's new name
        $Name,
        [Parameter()]
        [string]
        #The ID of the folder to move it into, 0 is the root folder
        $ParentFolderId
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("list folder $FolderId", 'Update')){ return }
        $Folder = $null
        if($Name){
            $Folder = (Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/folders/$FolderId/rename" -Method Put -Query @{ newFolderName = $Name }).folder
        }
        if($ParentFolderId){
            $Folder = (Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/folders/$FolderId/move/$ParentFolderId" -Method Put).folder
        }
        $Folder
    }
}
