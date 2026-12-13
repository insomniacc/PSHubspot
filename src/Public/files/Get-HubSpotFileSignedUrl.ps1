function Get-HubSpotFileSignedUrl {
    <#
    .SYNOPSIS
        Creates a temporary URL to a private file
    .DESCRIPTION
        Returns a signed URL that gives access to a file, or a resized copy of an image, until it expires.
    .OUTPUTS
        PSCustomObject. url, expiresAt, name, extension, type, size, height and width.
    .EXAMPLE
        (Get-HubSpotFileSignedUrl -Id 537536055520 -ExpirationSeconds 600).url
    .EXAMPLE
        Get-HubSpotFileSignedUrl -Id 537536055520 -Size thumb
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The file ID
        $Id,
        [Parameter()]
        [int]
        #How long the URL works for, in seconds
        $ExpirationSeconds,
        [Parameter()]
        [ValidateSet('thumb', 'icon', 'medium', 'preview')]
        [string]
        #Returns a URL to a resized copy of an image
        $Size,
        [Parameter()]
        [switch]
        #Enlarges an image smaller than -Size
        $Upscale
    )

    process {
        $Query = @{ size = $Size }
        if($ExpirationSeconds){ $Query.expirationSeconds = $ExpirationSeconds }
        if($Upscale){ $Query.upscale = $true }
        Invoke-HubSpotRestMethod -Uri "files/2026-09/files/$Id/signed-url" -Query $Query
    }
}
