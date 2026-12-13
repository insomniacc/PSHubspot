function Get-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Retrieves HubDB tables
    .DESCRIPTION
        Lists the account's published HubDB tables, or returns one by ID or name. -Draft returns the draft versions instead, which include unpublished tables and changes.
        HubDB needs Content Hub or Marketing Hub Professional.
    .OUTPUTS
        PSCustomObject. Tables with id, name, label, columns, rowCount, published and publishedAt.
    .EXAMPLE
        Get-HubSpotHubDbTable -Draft -UpdatedAfter (Get-Date).AddDays(-7)
    .EXAMPLE
        Get-HubSpotHubDbTable -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Table', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table,
        [switch]
        #Returns the draft versions of the tables
        $Draft,
        [switch]
        #Returns archived tables
        $Archived,
        [Parameter(ParameterSetName = 'Table')]
        [switch]
        #Returns the IDs of rows foreign ID columns point to
        $IncludeForeignIds,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns tables created after this time
        $CreatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns tables created before this time
        $CreatedBefore,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns tables updated after this time
        $UpdatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns tables updated before this time
        $UpdatedBefore,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Fields to sort by, e.g name, or -updatedAt for descending order
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of tables to return
        $Limit = 0
    )

    process {
        $Uri = 'cms/hubdb/2026-09/tables'
        if($Table){
            $Query = @{ archived = [bool]$Archived; includeForeignIds = [bool]$IncludeForeignIds }
            Invoke-HubSpotRestMethod -Uri "$Uri/$Table$(if($Draft){ '/draft' })" -Query $Query
        }else{
            $Query = @{ archived = [bool]$Archived; sort = $Sort; limit = 100 }
            if($CreatedAfter){ $Query.createdAfter = $CreatedAfter.ToUniversalTime().ToString('o') }
            if($CreatedBefore){ $Query.createdBefore = $CreatedBefore.ToUniversalTime().ToString('o') }
            if($UpdatedAfter){ $Query.updatedAfter = $UpdatedAfter.ToUniversalTime().ToString('o') }
            if($UpdatedBefore){ $Query.updatedBefore = $UpdatedBefore.ToUniversalTime().ToString('o') }
            Invoke-HubSpotRestMethod -Uri "$Uri$(if($Draft){ '/draft' })" -Query $Query -Paginate -Limit $Limit
        }
    }
}
