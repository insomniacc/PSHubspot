function Get-HubSpotHubDbRow {
    <#
    .SYNOPSIS
        Retrieves HubDB table rows
    .DESCRIPTION
        Returns a HubDB table's published rows, or with -Draft its draft rows. -RowId returns specific rows (several are read in one batch call).
        -Filter adds HubDB's column filters, e.g @{ price__gt = 10; 'title__contains' = 'pro' }.
    .OUTPUTS
        PSCustomObject. Rows with id, name, path, values, childTableId, createdAt, updatedAt and publishedAt.
    .EXAMPLE
        Get-HubSpotHubDbRow -Table products -Filter @{ price__gt = 10 } -Sort '-price'
    .EXAMPLE
        Get-HubSpotHubDbRow -Table products -RowId 537513035985 -Draft
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The rows' IDs
        $RowId,
        [switch]
        #Returns the draft rows
        $Draft,
        [Parameter(ParameterSetName = 'List')]
        [hashtable]
        #Column filters, e.g @{ price__gt = 10 }
        $Filter,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #The columns to return, by default all
        $Properties,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Columns to sort by, e.g -price for descending order
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Returns archived rows
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of rows to return
        $Limit = 0
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        if($RowId){ $RowId | ForEach-Object { $Ids.Add($_) } }
    }

    end {
        $Uri = "cms/hubdb/2026-09/tables/$Table/rows"
        $DraftPath = if($Draft){ '/draft' }
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "$Uri/$($Ids[0])$DraftPath"
        }elseif($Ids.Count){
            for($Index = 0; $Index -lt $Ids.Count; $Index += 100){
                $Body = @{ inputs = $Ids.GetRange($Index, [Math]::Min(100, $Ids.Count - $Index)).ToArray() }
                (Invoke-HubSpotRestMethod -Uri "$Uri$DraftPath/batch/read" -Method Post -Body $Body).results
            }
        }else{
            $Query = @{ properties = $Properties; sort = $Sort; archived = [bool]$Archived; limit = 1000 }
            if($Filter){ foreach($Key in $Filter.Keys){ $Query[$Key] = $Filter[$Key] } }
            Invoke-HubSpotRestMethod -Uri "$Uri$DraftPath" -Query $Query -Paginate -Limit $Limit
        }
    }
}
