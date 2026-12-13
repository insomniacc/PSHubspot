function New-HubSpotFileFolder {
    <#
    .SYNOPSIS
        Creates a folder in the file manager
    .DESCRIPTION
        Creates a folder at the top level, or in a parent folder given by ID or path.
    .OUTPUTS
        PSCustomObject. The new folder, including its id and path.
    .EXAMPLE
        New-HubSpotFileFolder -Name images
    .EXAMPLE
        New-HubSpotFileFolder -Name 2026 -ParentPath /images
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The folder name
        $Name,
        [Parameter()]
        [string]
        #The ID of the parent folder
        $ParentFolderId,
        [Parameter()]
        [string]
        #The path of the parent folder, e.g /images
        $ParentPath
    )

    $Body = @{ name = $Name }
    if($ParentFolderId){ $Body.parentFolderId = $ParentFolderId }
    if($ParentPath){ $Body.parentPath = $ParentPath }
    if($PSCmdlet.ShouldProcess($Name, 'Create folder')){
        Invoke-HubSpotRestMethod -Uri 'files/2026-09/folders' -Method Post -Body $Body
    }
}
