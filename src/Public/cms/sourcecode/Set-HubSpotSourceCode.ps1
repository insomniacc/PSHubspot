function Set-HubSpotSourceCode {
    <#
    .SYNOPSIS
        Uploads a file to the CMS developer file system
    .DESCRIPTION
        Creates or replaces a file in the developer file system. -NoClobber fails instead of replacing an existing file.
    .OUTPUTS
        PSCustomObject. The file's metadata.
    .EXAMPLE
        Set-HubSpotSourceCode -Path 'my-theme/css/main.css' -File ./main.css
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The file's path in the developer file system
        $Path,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The local file to upload
        $File,
        [ValidateSet('draft', 'published')]
        [string]
        #The file system's environment
        $Environment = 'published',
        [switch]
        #Fails if a file already exists at the path
        $NoClobber
    )

    $Item = Get-Item -LiteralPath $File -ErrorAction Stop
    $RemotePath = ($Path.TrimStart('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
    if($PSCmdlet.ShouldProcess("$Environment/$Path", 'Upload')){
        Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/$Environment/content/$RemotePath" -Method $(if($NoClobber){ 'Post' }else{ 'Put' }) -Form @{ file = $Item }
    }
}
