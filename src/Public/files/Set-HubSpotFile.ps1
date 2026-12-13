function Set-HubSpotFile {
    <#
    .SYNOPSIS
        Updates a file in the file manager
    .DESCRIPTION
        Renames or moves a file, or changes its access, expiry or whether it can be used in content. Only the given settings change.
        -File replaces the file's content, keeping its ID and URL.
    .OUTPUTS
        PSCustomObject. The updated file.
    .EXAMPLE
        Set-HubSpotFile -Id 537536055520 -Name 'logo-2027' -FolderPath /images/archive
    .EXAMPLE
        Set-HubSpotFile -Id 537536055520 -File ./logo.png
        Replaces the file's content
    .EXAMPLE
        Get-HubSpotFile -FolderId 537541106935 | Set-HubSpotFile -Access PRIVATE
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Properties')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The file ID
        $Id,
        [Parameter(ParameterSetName = 'Properties')]
        [string]
        #The new name, without the extension
        $Name,
        [Parameter(ParameterSetName = 'Properties')]
        [string]
        #Moves the file into this folder
        $FolderId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]
        #Moves the file into the folder with this path
        $FolderPath,
        [Parameter()]
        [ValidateSet('PUBLIC_INDEXABLE', 'PUBLIC_NOT_INDEXABLE', 'HIDDEN_INDEXABLE', 'HIDDEN_NOT_INDEXABLE', 'HIDDEN_PRIVATE', 'PRIVATE', 'HIDDEN_SENSITIVE', 'SENSITIVE')]
        [string]
        #Who can see the file and whether search engines index it
        $Access,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]
        #Whether the file can be used in content
        $IsUsableInContent,
        [Parameter(ParameterSetName = 'Properties')]
        [datetime]
        #When the file expires
        $ExpiresAt,
        [Parameter(ParameterSetName = 'Properties')]
        [switch]
        #Removes the file's expiry
        $ClearExpires,
        [Parameter(Mandatory, ParameterSetName = 'Content')]
        [System.IO.FileInfo]
        #A local file to replace the content with
        $File
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("file $Id", 'Update')){ return }
        if($File){
            $FileOptions = @{}
            if($Access){ $FileOptions.access = $Access }
            #? HubSpot requires options when replacing, even empty ones
            return Invoke-HubSpotRestMethod -Uri "files/2026-09/files/$Id" -Method Put -Form @{ file = $File; options = $FileOptions }
        }
        $Body = @{ clearExpires = $ClearExpires.IsPresent }
        if($Name){ $Body.name = $Name }
        if($FolderId){ $Body.parentFolderId = $FolderId }
        if($FolderPath){ $Body.parentFolderPath = $FolderPath }
        if($Access){ $Body.access = $Access }
        if($PSBoundParameters.ContainsKey('IsUsableInContent')){ $Body.isUsableInContent = $IsUsableInContent }
        if($ExpiresAt){ $Body.expiresAt = $ExpiresAt.ToUniversalTime().ToString('o') }
        Invoke-HubSpotRestMethod -Uri "files/2026-09/files/$Id" -Method Patch -Body $Body
    }
}
