function New-HubSpotDataSource {
    <#
    .SYNOPSIS
        Creates a Data Studio data source
    .DESCRIPTION
        Creates a data source from a file (CSV, TSV, XLS or XLSX, up to 512 MB) or from records (up to 100,000, add more with Add-HubSpotDataSourceRecord).
        Column types are STRING, BOOL, DATETIME, DATE, INTEGER or DECIMAL. Records must be flat: no nested objects or arrays.
    .OUTPUTS
        PSCustomObject. datasourceId, datasourceName, previewLink and createdAt.
    .EXAMPLE
        New-HubSpotDataSource -File (Get-Item .\sales.csv) -Column ([ordered]@{ region = 'STRING'; amount = 'DECIMAL' })
    .EXAMPLE
        New-HubSpotDataSource -Name 'Signups' -Column ([ordered]@{ id = 'INTEGER'; signup_date = 'DATE' }) -RecordId id -Data @{ id = 1; signup_date = '2026-01-01' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/create-datasource
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Json')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'File')]
        [System.IO.FileInfo]
        #The file
        $File,
        [Parameter(Mandatory, ParameterSetName = 'Json')]
        [Parameter(ParameterSetName = 'File')]
        [string]
        #The data source's name, unique in the account, by default the file's name
        $Name,
        [Parameter(Mandatory)]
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
        #The STRING or INTEGER column that identifies records: pushed records with the same value update them
        $RecordId,
        [Parameter(ParameterSetName = 'Json')]
        [object[]]
        #The records, as hashtables or objects
        $Data = @()
    )

    $Columns = @(foreach($Key in $Column.Keys){ @{ name = $Key; type = $Column[$Key] } })
    if(-not $PSCmdlet.ShouldProcess("data source $(if($Name){ $Name }else{ $File.Name })", 'Create')){ return }
    if($File){
        $Request = @{ datasourceType = 'FILE'; config = @{ file = @{ columns = $Columns; headerRowIndex = $HeaderRow; sheetIndex = $SheetIndex } } }
        if($Name){ $Request.datasourceName = $Name }
        Invoke-HubSpotRestMethod -Uri 'data-studio/data-source/2026-09' -Method Post -Form @{ file = $File; request = $Request }
    }else{
        $Json = @{ columns = $Columns; data = @($Data) }
        if($RecordId){ $Json.recordId = $RecordId }
        Invoke-HubSpotRestMethod -Uri 'data-studio/data-source/2026-09/json' -Method Post -Body @{ datasourceName = $Name; config = @{ json = $Json } }
    }
}
