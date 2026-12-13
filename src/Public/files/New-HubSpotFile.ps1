function New-HubSpotFile {
    <#
    .SYNOPSIS
        Uploads a file to the file manager
    .DESCRIPTION
        Uploads a local file into a folder, given by ID or path (created if missing). Files are private unless -Access says otherwise.
        To upload from a URL, use Import-HubSpotFile.
    .OUTPUTS
        PSCustomObject. The new file, including its id and url.
    .EXAMPLE
        New-HubSpotFile -File ./logo.png -FolderPath /images -Access PUBLIC_NOT_INDEXABLE
    .EXAMPLE
        Get-ChildItem ./invoices -Filter *.pdf | New-HubSpotFile -FolderId 537541106935
    .EXAMPLE
        New-HubSpotFile -File ./logo.png -FolderPath /images -Options @{ duplicateValidationStrategy = 'RETURN_EXISTING'; duplicateValidationScope = 'EXACT_FOLDER' }
        Returns the existing file instead when the folder already holds the same file
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'FolderPath')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline)]
        [System.IO.FileInfo]
        #The local file
        $File,
        [Parameter(Mandatory, ParameterSetName = 'FolderId')]
        [string]
        #The ID of the folder to upload into
        $FolderId,
        [Parameter(Mandatory, ParameterSetName = 'FolderPath')]
        [string]
        #The path of the folder to upload into, e.g /images
        $FolderPath,
        [Parameter()]
        [string]
        #The file's name in HubSpot, with its extension (without it the file's path has none), by default the local file's name
        $Name,
        [Parameter()]
        [ValidateSet('PUBLIC_INDEXABLE', 'PUBLIC_NOT_INDEXABLE', 'HIDDEN_INDEXABLE', 'HIDDEN_NOT_INDEXABLE', 'HIDDEN_PRIVATE', 'PRIVATE', 'HIDDEN_SENSITIVE', 'SENSITIVE')]
        [string]
        #Who can see the file and whether search engines index it
        $Access = 'PRIVATE',
        [Parameter()]
        [hashtable]
        #Other upload options, e.g @{ overwrite = $true; ttl = 'P3M'; duplicateValidationStrategy = 'REJECT' }
        $Options
    )

    process {
        $FileOptions = @{ access = $Access }
        if($Options){ foreach($Key in $Options.Keys){ $FileOptions[$Key] = $Options[$Key] } }
        $Form = @{ file = $File; options = $FileOptions }
        if($FolderId){ $Form.folderId = $FolderId }else{ $Form.folderPath = $FolderPath }
        if($Name){ $Form.fileName = $Name }
        if($PSCmdlet.ShouldProcess("$($File.Name) to $FolderId$FolderPath", 'Upload')){
            Invoke-HubSpotRestMethod -Uri 'files/2026-09/files' -Method Post -Form $Form
        }
    }
}
