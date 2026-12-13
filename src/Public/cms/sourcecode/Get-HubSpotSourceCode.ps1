function Get-HubSpotSourceCode {
    <#
    .SYNOPSIS
        Downloads a file from the CMS developer file system
    .DESCRIPTION
        Returns the contents of a template, module, theme or other file in the developer file system, or with -OutFile saves it.
        -Metadata returns the file's or folder's metadata instead (a folder's lists its children; @root is the top folder).
    .OUTPUTS
        System.String, System.IO.FileInfo with -OutFile, or PSCustomObject with -Metadata (id, name, folder, children, hash, updatedAt).
    .EXAMPLE
        Get-HubSpotSourceCode -Path 'my-theme/css/main.css'
    .EXAMPLE
        Get-HubSpotSourceCode -Path '@root' -Metadata
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Content')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The file's path in the developer file system
        $Path,
        [ValidateSet('draft', 'published')]
        [string]
        #The file system's environment
        $Environment = 'published',
        [Parameter(ParameterSetName = 'Content')]
        [string]
        #Saves the file here instead of returning its contents
        $OutFile,
        [Parameter(Mandatory, ParameterSetName = 'Metadata')]
        [switch]
        #Returns the file's or folder's metadata
        $Metadata
    )

    process {
        $RemotePath = ($Path.TrimStart('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
        if($Metadata){
            Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/$Environment/metadata/$RemotePath"
        }elseif($OutFile){
            $File = $PSCmdlet.GetUnresolvedProviderPathFromPSPath($OutFile)
            Invoke-HubSpotWebRequest -Uri "cms/source-code/2026-09/$Environment/content/$RemotePath" -OutFile $File
            Get-Item -LiteralPath $File
        }else{
            Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/$Environment/content/$RemotePath"
        }
    }
}
