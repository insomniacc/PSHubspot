function Add-HubSpotDataSourceRecord {
    <#
    .SYNOPSIS
        Adds records to a JSON data source
    .DESCRIPTION
        Pushes records to a JSON data source in batches of 100,000. With a record ID column, records with an existing ID update it, the others are added.
    .OUTPUTS
        PSCustomObject. datasourceId, datasourceName and previewLink, per batch.
    .EXAMPLE
        Import-Csv .\signups.csv | Add-HubSpotDataSourceRecord -Id 145431997
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The data source ID
        $Id,
        [Parameter(Mandatory, ValueFromPipeline)]
        [object[]]
        #The records, as hashtables or objects with the data source's columns
        $Record
    )

    begin {
        $Batch = [System.Collections.Generic.List[object]]::new()
        $Send = { Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$Id/data-push" -Method Post -Body @{ data = $Batch.ToArray() }; $Batch.Clear() }
    }
    process {
        foreach($Item in $Record){
            if($PSCmdlet.ShouldProcess("data source $Id", 'Add record')){ $Batch.Add($Item) }
            if($Batch.Count -eq 100000){ . $Send }
        }
    }
    end {
        if($Batch.Count){ . $Send }
    }
}
