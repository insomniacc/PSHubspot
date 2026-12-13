function Expand-HubSpotSourceCodeArchive {
    <#
    .SYNOPSIS
        Extracts a zip file in the CMS developer file system
    .DESCRIPTION
        Starts extracting a zip file already uploaded to the developer file system (see Set-HubSpotSourceCode). Its contents are extracted to the top folder.
        Extraction runs in the background: -Wait waits for it to finish, otherwise check it with Get-HubSpotSourceCodeExtraction.
    .OUTPUTS
        PSCustomObject. The task (id and status link), or with -Wait its final status.
    .EXAMPLE
        Set-HubSpotSourceCode -Path 'my-theme.zip' -File ./my-theme.zip
        Expand-HubSpotSourceCodeArchive -Path 'my-theme.zip' -Wait
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The zip file's path in the developer file system
        $Path,
        [switch]
        #Waits for the extraction to finish
        $Wait
    )

    if(-not $PSCmdlet.ShouldProcess($Path, 'Extract')){ return }
    $Task = Invoke-HubSpotRestMethod -Uri 'cms/source-code/2026-09/extract/async' -Method Post -Body @{ path = '/' + $Path.TrimStart('/') }
    if(-not $Wait -or -not $Task){ return $Task }
    do{
        Start-Sleep -Seconds 1
        $Status = Get-HubSpotSourceCodeExtraction -TaskId $Task.id
        #? Stops when the status call fails (it writes the error), rather than polling forever
    }while($Status -and $Status.status -notin 'COMPLETE', 'CANCELED')
    $Status
}
