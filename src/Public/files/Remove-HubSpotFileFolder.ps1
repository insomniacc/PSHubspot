function Remove-HubSpotFileFolder {
    <#
    .SYNOPSIS
        Deletes a folder from the file manager
    .DESCRIPTION
        Deletes a folder, given by ID or path.
    .EXAMPLE
        Remove-HubSpotFileFolder -Id 537541106935
    .EXAMPLE
        Remove-HubSpotFileFolder -Path /images/old
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string]
        #The folder ID
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Path')]
        [string]
        #The folder's path, e.g /images/old
        $Path
    )

    process {
        $Folder = if($Id){ $Id }else{ ($Path.Trim('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/' }
        if($PSCmdlet.ShouldProcess("folder $Id$Path", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "files/2026-09/folders/$Folder" -Method Delete
        }
    }
}
