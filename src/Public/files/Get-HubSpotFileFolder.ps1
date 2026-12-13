function Get-HubSpotFileFolder {
    <#
    .SYNOPSIS
        Retrieves folders from the file manager
    .DESCRIPTION
        Returns folders by ID or by path, or searches them by name, parent folder or any other search filter.
    .OUTPUTS
        PSCustomObject. id, name, path, parentFolderId, createdAt, updatedAt and archived.
    .EXAMPLE
        Get-HubSpotFileFolder -Path /images
    .EXAMPLE
        Get-HubSpotFileFolder -ParentFolderId 537541106935
    .EXAMPLE
        Get-HubSpotFileFolder -Filter @{ path = '/images/2026' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Search')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The folder IDs
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Path')]
        [string]
        #The folder's path, e.g /images
        $Path,
        [Parameter(ParameterSetName = 'Search')]
        [string]
        #Folders with this name
        $Name,
        [Parameter(ParameterSetName = 'Search')]
        [string[]]
        #Folders in these folders
        $ParentFolderId,
        [Parameter(ParameterSetName = 'Search')]
        [hashtable]
        #Other search filters, e.g @{ createdAtGte = '2026-01-01T00:00:00Z' }
        $Filter,
        [Parameter(ParameterSetName = 'Search')]
        [string[]]
        #Properties to sort by, e.g -name for descending order
        $Sort,
        [Parameter(ParameterSetName = 'Search')]
        [int]
        #The maximum number of folders to return
        $Limit = 0,
        [Parameter()]
        [string[]]
        #The properties to return, by default all
        $Property
    )

    process {
        switch($PSCmdlet.ParameterSetName){
            'Id' { foreach($FolderId in $Id){ Invoke-HubSpotRestMethod -Uri "files/2026-09/folders/$FolderId" -Query @{ properties = $Property } } }
            'Path' { Invoke-HubSpotRestMethod -Uri "files/2026-09/folders/$(($Path.Trim('/') -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/')" -Query @{ properties = $Property } }
            'Search' {
                $Query = @{ name = $Name; parentFolderIds = $ParentFolderId; sort = $Sort; properties = $Property; limit = 100 }
                if($Filter){ foreach($Key in $Filter.Keys){ $Query[$Key] = $Filter[$Key] } }
                Invoke-HubSpotRestMethod -Uri 'files/2026-09/folders/search' -Query $Query -Paginate -Limit $Limit
            }
        }
    }
}
