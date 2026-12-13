function Set-HubSpotFileFolder {
    <#
    .SYNOPSIS
        Renames or moves a folder in the file manager
    .DESCRIPTION
        Renames a folder or moves it into another folder. -Async runs the change in the background, for folders with many files: it returns the task, or with -Wait its result.
    .OUTPUTS
        PSCustomObject. The updated folder, or with -Async the task (id), or with -Async -Wait the task's status and result (the folder).
    .EXAMPLE
        Set-HubSpotFileFolder -Id 537541106935 -Name images-2026
    .EXAMPLE
        Set-HubSpotFileFolder -Id 537541106935 -ParentFolderId 537541106936 -Async -Wait
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The folder ID
        $Id,
        [Parameter()]
        [string]
        #The new name
        $Name,
        [Parameter()]
        [string]
        #Moves the folder into this folder
        $ParentFolderId,
        [Parameter()]
        [switch]
        #Runs the change in the background
        $Async,
        [Parameter()]
        [switch]
        #With -Async, waits for the change to finish
        $Wait
    )

    process {
        $Body = @{}
        if($Name){ $Body.name = $Name }
        if($ParentFolderId){ $Body.parentFolderId = $ParentFolderId }
        if(-not $PSCmdlet.ShouldProcess("folder $Id", 'Update')){ return }
        if(-not $Async){ return Invoke-HubSpotRestMethod -Uri "files/2026-09/folders/$Id" -Method Patch -Body $Body }
        $Task = Invoke-HubSpotRestMethod -Uri 'files/2026-09/folders/update/async' -Method Post -Body ($Body + @{ id = $Id })
        if(-not $Wait -or -not $Task){ return $Task }
        do{
            Start-Sleep -Seconds 1
            $Status = Get-HubSpotFileFolderUpdate -TaskId $Task.id
            #? Stops when the status call fails (it writes the error), rather than polling forever
        }while($Status -and $Status.status -notin 'COMPLETE', 'CANCELED')
        $Status
    }
}
