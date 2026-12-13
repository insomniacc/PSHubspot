function Remove-HubSpotSourceCode {
    <#
    .SYNOPSIS
        Deletes a file or folder from the CMS developer file system
    .DESCRIPTION
        Deletes a file, or a folder with its contents, from the developer file system.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotSourceCode -Path 'old-theme'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The file's or folder's path in the developer file system
        $Path,
        [ValidateSet('draft', 'published')]
        [string]
        #The file system's environment
        $Environment = 'published'
    )

    process {
        $RemotePath = ($Path.TrimStart('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
        if($PSCmdlet.ShouldProcess("$Environment/$Path", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/$Environment/content/$RemotePath" -Method Delete
        }
    }
}
