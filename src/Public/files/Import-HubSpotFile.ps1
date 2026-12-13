function Import-HubSpotFile {
    <#
    .SYNOPSIS
        Imports a file into the file manager from a URL
    .DESCRIPTION
        Starts HubSpot downloading the file at a URL into a folder, given by ID or path. Returns the import task, or with -Wait its result.
        Files are private unless -Access says otherwise.
    .OUTPUTS
        PSCustomObject. The task (id), or with -Wait the task's status and result (the new file).
    .EXAMPLE
        Import-HubSpotFile -Url 'https://www.example.com/logo.png' -FolderPath /images -Access PUBLIC_NOT_INDEXABLE -Wait
    .EXAMPLE
        Import-HubSpotFile -Url 'https://www.example.com/report.pdf' -FolderId 537541106935 -Name 'report-2026' -DuplicateValidationStrategy RETURN_EXISTING
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'FolderPath')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The URL to download the file from
        $Url,
        [Parameter(Mandatory, ParameterSetName = 'FolderId')]
        [string]
        #The ID of the folder to import into
        $FolderId,
        [Parameter(Mandatory, ParameterSetName = 'FolderPath')]
        [string]
        #The path of the folder to import into, e.g /images
        $FolderPath,
        [Parameter()]
        [string]
        #The file's name in HubSpot
        $Name,
        [Parameter()]
        [ValidateSet('PUBLIC_INDEXABLE', 'PUBLIC_NOT_INDEXABLE', 'HIDDEN_INDEXABLE', 'HIDDEN_NOT_INDEXABLE', 'HIDDEN_PRIVATE', 'PRIVATE', 'HIDDEN_SENSITIVE', 'SENSITIVE')]
        [string]
        #Who can see the file and whether search engines index it
        $Access = 'PRIVATE',
        [Parameter()]
        [ValidateSet('NONE', 'REJECT', 'RETURN_EXISTING')]
        [string]
        #What to do when the same file is already in the file manager
        $DuplicateValidationStrategy = 'NONE',
        [Parameter()]
        [ValidateSet('ENTIRE_PORTAL', 'EXACT_FOLDER')]
        [string]
        #Where to look for the same file
        $DuplicateValidationScope = 'ENTIRE_PORTAL',
        [Parameter()]
        [switch]
        #Replaces a file with the same name in the folder
        $Overwrite,
        [Parameter()]
        [hashtable]
        #Other import settings, e.g @{ ttl = 'P3M' }
        $Options,
        [Parameter()]
        [switch]
        #Waits for the import to finish
        $Wait
    )

    process {
        $Body = @{ url = $Url; access = $Access; duplicateValidationStrategy = $DuplicateValidationStrategy; duplicateValidationScope = $DuplicateValidationScope; overwrite = $Overwrite.IsPresent }
        if($FolderId){ $Body.folderId = $FolderId }else{ $Body.folderPath = $FolderPath }
        if($Name){ $Body.name = $Name }
        if($Options){ foreach($Key in $Options.Keys){ $Body[$Key] = $Options[$Key] } }
        if(-not $PSCmdlet.ShouldProcess($Url, 'Import')){ return }
        $Task = Invoke-HubSpotRestMethod -Uri 'files/2026-09/files/import-from-url/async' -Method Post -Body $Body
        if(-not $Wait -or -not $Task){ return $Task }
        do{
            Start-Sleep -Seconds 1
            $Status = Get-HubSpotFileImport -TaskId $Task.id
            #? Stops when the status call fails (it writes the error), rather than polling forever
        }while($Status -and $Status.status -notin 'COMPLETE', 'CANCELED')
        $Status
    }
}
