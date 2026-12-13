function Import-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Imports rows into a HubDB table's draft
    .DESCRIPTION
        Imports a CSV or Excel file's rows into a HubDB table's draft; publish them with Publish-HubSpotHubDbTable.
        -ColumnMapping maps the file's column numbers (from 1) to the table's column names.
    .OUTPUTS
        PSCustomObject. rowsImported, duplicateRows, rowLimitExceeded and errors.
    .EXAMPLE
        Import-HubSpotHubDbTable -Table products -Path ./products.csv -ColumnMapping @{ 1 = 'title'; 2 = 'price' } -SkipRows 1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The file to import
        $Path,
        [Parameter(Mandatory)]
        [hashtable]
        #The file's column numbers (from 1) and the table columns they go into
        $ColumnMapping,
        [int]
        #The number of rows to skip at the start of the file, e.g 1 for a header
        $SkipRows = 0,
        [string]
        #The separator between columns in a CSV file
        $Separator = ',',
        [int]
        #The file's column with row IDs (hs_id), to update existing rows instead of adding them
        $IdSourceColumn,
        [switch]
        #Deletes the table's rows before importing
        $ResetTable
    )

    $File = Get-Item -LiteralPath $Path -ErrorAction Stop
    $Config = @{
        skipRows = $SkipRows; separator = $Separator; resetTable = [bool]$ResetTable; encoding = 'utf-8'
        format = $File.Extension.TrimStart('.').ToLower()
        columnMappings = @($ColumnMapping.Keys | ForEach-Object { @{ source = [int]$_; target = $ColumnMapping[$_] } })
    }
    if($IdSourceColumn){ $Config.idSourceColumn = $IdSourceColumn }
    if($PSCmdlet.ShouldProcess("HubDB table $Table", "Import $($File.Name)")){
        Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/draft/import" -Method Post -Form @{ config = $Config; file = $File }
    }
}
