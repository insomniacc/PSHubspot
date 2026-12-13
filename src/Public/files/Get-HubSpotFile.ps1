function Get-HubSpotFile {
    <#
    .SYNOPSIS
        Retrieves files from the file manager
    .DESCRIPTION
        Returns files by ID or by path, or searches the file manager by name, folder, extension, type or any other search filter.
    .OUTPUTS
        PSCustomObject. id, name, path, parentFolderId, size, type, extension, access, url and the other file properties.
    .EXAMPLE
        Get-HubSpotFile -Id 537536055520
    .EXAMPLE
        Get-HubSpotFile -Path '/images/logo.png'
    .EXAMPLE
        Get-HubSpotFile -FolderId 537541106935 -Extension png -Sort -size
    .EXAMPLE
        Get-HubSpotFile -Filter @{ sizeGte = 1MB; isUsableInContent = $true }
        Files of at least 1 MB that can be used in content
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Search')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The file IDs
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Path')]
        [string]
        #The file's path in the file manager, e.g /images/logo.png
        $Path,
        [Parameter(ParameterSetName = 'Search')]
        [string]
        #Files with this name, without the extension
        $Name,
        [Parameter(ParameterSetName = 'Search')]
        [string[]]
        #Files in these folders
        $FolderId,
        [Parameter(ParameterSetName = 'Search')]
        [string]
        #Files with this extension, e.g png
        $Extension,
        [Parameter(ParameterSetName = 'Search')]
        [ValidateSet('IMG', 'DOCUMENT', 'AUDIO', 'MOVIE', 'OTHER')]
        [string]
        #Files of this type
        $Type,
        [Parameter(ParameterSetName = 'Search')]
        [datetime]
        #Files created after this time
        $CreatedAfter,
        [Parameter(ParameterSetName = 'Search')]
        [datetime]
        #Files updated after this time
        $UpdatedAfter,
        [Parameter(ParameterSetName = 'Search')]
        [hashtable]
        #Other search filters, e.g @{ sizeGte = 1MB; allowsAnonymousAccess = $false }
        $Filter,
        [Parameter(ParameterSetName = 'Search')]
        [string[]]
        #Properties to sort by, e.g -size for descending order
        $Sort,
        [Parameter(ParameterSetName = 'Search')]
        [int]
        #The maximum number of files to return
        $Limit = 0,
        [Parameter()]
        [string[]]
        #The properties to return, by default all
        $Property
    )

    process {
        switch($PSCmdlet.ParameterSetName){
            'Id' { foreach($FileId in $Id){ Invoke-HubSpotRestMethod -Uri "files/2026-09/files/$FileId" -Query @{ properties = $Property } } }
            'Path' { (Invoke-HubSpotRestMethod -Uri "files/2026-09/files/stat/$(($Path.Trim('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/')" -Query @{ properties = $Property }).file }
            'Search' {
                $Query = @{ name = $Name; parentFolderIds = $FolderId; extension = $Extension; type = $Type; sort = $Sort; properties = $Property; limit = 100 }
                if($CreatedAfter){ $Query.createdAtGte = $CreatedAfter.ToUniversalTime().ToString('o') }
                if($UpdatedAfter){ $Query.updatedAtGte = $UpdatedAfter.ToUniversalTime().ToString('o') }
                if($Filter){ foreach($Key in $Filter.Keys){ $Query[$Key] = $Filter[$Key] } }
                Invoke-HubSpotRestMethod -Uri 'files/2026-09/files/search' -Query $Query -Paginate -Limit $Limit
            }
        }
    }
}
