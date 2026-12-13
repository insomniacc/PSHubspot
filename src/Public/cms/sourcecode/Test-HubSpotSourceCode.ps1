function Test-HubSpotSourceCode {
    <#
    .SYNOPSIS
        Validates a file for the CMS developer file system
    .DESCRIPTION
        Checks a local file (e.g a HubL template) as if it were uploaded to the path, without uploading it.
        Returns $true when it is valid; otherwise $false, with HubSpot's message as a warning.
    .OUTPUTS
        System.Boolean.
    .EXAMPLE
        Test-HubSpotSourceCode -Path 'my-theme/templates/home.html' -File ./home.html
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding()]
    [OutputType([bool])]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The file's path in the developer file system
        $Path,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The local file to validate
        $File,
        [ValidateSet('draft', 'published')]
        [string]
        #The file system's environment
        $Environment = 'published'
    )

    $Item = Get-Item -LiteralPath $File -ErrorAction Stop
    $RemotePath = ($Path.TrimStart('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
    try {
        Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/$Environment/validate/$RemotePath" -Method Post -Form @{ file = $Item } -ErrorAction Stop | Out-Null
        $true
    } catch {
        Write-Warning $_.Exception.Message
        $false
    }
}
