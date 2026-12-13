function Set-HubSpotDataSource {
    <#
    .SYNOPSIS
        Renames or replaces a Data Studio data source
    .DESCRIPTION
        Renames a data source, uploads a new file to a file data source, or changes the columns and loads records of a JSON data source.
        New columns must include every column in use: columns left out are dropped.
        Records given with -Data replace all of a JSON data source's records; to add or update records by ID, use Add-HubSpotDataSourceRecord.
    .OUTPUTS
        PSCustomObject. datasourceId, datasourceName, previewLink, createdAt and updatedAt.
    .EXAMPLE
        Set-HubSpotDataSource -Id 145431997 -Name 'Signups 2026'
    .EXAMPLE
        Set-HubSpotDataSource -Id 145431998 -File (Get-Item .\sales.csv)
    .EXAMPLE
        Set-HubSpotDataSource -Id 145431997 -Name 'Signups' -Column ([ordered]@{ id = 'INTEGER'; signup_date = 'DATE'; country = 'STRING' }) -RecordId id -Data @{ id = 3; signup_date = '2026-01-04'; country = 'UK' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/update-datasource
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Rename')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('datasourceId')]
        [string]
        #The data source ID
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Rename')]
        [Parameter(Mandatory, ParameterSetName = 'Json')]
        [Parameter(ParameterSetName = 'File')]
        [string]
        #The data source's name, HubSpot requires it when changing a JSON data source
        $Name,
        [Parameter(Mandatory, ParameterSetName = 'File')]
        [System.IO.FileInfo]
        #The new file
        $File,
        [Parameter(ParameterSetName = 'File')]
        [Parameter(Mandatory, ParameterSetName = 'Json')]
        [System.Collections.IDictionary]
        #The column types by column name, e.g [ordered]@{ id = 'INTEGER'; name = 'STRING' }
        $Column,
        [Parameter(ParameterSetName = 'File')]
        [int]
        #The row of the column headers, from 1
        $HeaderRow = 1,
        [Parameter(ParameterSetName = 'File')]
        [int]
        #The sheet of an XLS or XLSX file, from 0
        $SheetIndex = 0,
        [Parameter(ParameterSetName = 'Json')]
        [string]
        #The STRING or INTEGER column that identifies records
        $RecordId,
        [Parameter(ParameterSetName = 'Json')]
        [object[]]
        #Records to load
        $Data = @()
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("data source $Id", 'Update')){ return }
        $Columns = @(foreach($Key in $(if($Column){ $Column.Keys })){ @{ name = $Key; type = $Column[$Key] } })
        switch($PSCmdlet.ParameterSetName){
            'Rename' { Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$Id" -Method Patch -Body @{ datasourceName = $Name } }
            'File' {
                $Form = @{ file = $File }
                if($Name -or $Column){
                    $Form.request = @{ datasourceType = 'FILE' }
                    if($Name){ $Form.request.datasourceName = $Name }
                    if($Column){ $Form.request.config = @{ file = @{ columns = $Columns; headerRowIndex = $HeaderRow; sheetIndex = $SheetIndex } } }
                }
                Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$Id" -Method Put -Form $Form
            }
            'Json' {
                $Json = @{ columns = $Columns; data = @($Data) }
                if($RecordId){ $Json.recordId = $RecordId }
                Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$Id/json" -Method Put -Body @{ datasourceName = $Name; config = @{ json = $Json } }
            }
        }
    }
}
