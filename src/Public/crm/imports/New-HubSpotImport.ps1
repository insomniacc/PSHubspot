function New-HubSpotImport {
    <#
    .SYNOPSIS
        Imports records from a CSV or Excel file
    .DESCRIPTION
        Starts importing a file into one object type, mapping its columns (by header) to properties with -ColumnMapping.
        For several files or object types, give the whole import request with -Request; its files[].fileName must match the files in -Path.
        The import runs in the background: check it with Get-HubSpotImport and Get-HubSpotImportError.
    .OUTPUTS
        PSCustomObject. The import, with its id and state.
    .EXAMPLE
        New-HubSpotImport -Path ./contacts.csv -ObjectTypeId 0-1 -ColumnMapping @{ 'Email' = 'email'; 'First Name' = 'firstname' }
    .EXAMPLE
        $Request = @{
            name = 'Contacts and companies'
            files = @(@{ fileName = 'people.csv'; fileFormat = 'CSV'; fileImportPage = @{ hasHeader = $true; columnMappings = @(
                @{ columnObjectTypeId = '0-1'; columnName = 'Email'; propertyName = 'email' }
                @{ columnObjectTypeId = '0-2'; columnName = 'Company'; propertyName = 'name' }
            ) } })
        }
        New-HubSpotImport -Path ./people.csv -Request $Request
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Mapping')]
    param (
        [Parameter(Mandatory)]
        [string[]]
        #The files to import (CSV, XLS or XLSX)
        $Path,
        [Parameter(Mandatory, ParameterSetName = 'Mapping')]
        [string]
        #The object type ID to import into, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter(Mandatory, ParameterSetName = 'Mapping')]
        [hashtable]
        #Column headers and the properties they map to
        $ColumnMapping,
        [Parameter(ParameterSetName = 'Mapping')]
        [string]
        #The import's name, by default the file's name
        $Name,
        [Parameter(ParameterSetName = 'Mapping')]
        [ValidateSet('CREATE', 'UPDATE', 'UPSERT')]
        [string]
        #Whether existing records are updated, new ones created, or both
        $Operation = 'UPSERT',
        [Parameter(ParameterSetName = 'Mapping')]
        [ValidateSet('MONTH_DAY_YEAR', 'DAY_MONTH_YEAR', 'YEAR_MONTH_DAY')]
        [string]
        #The format of dates in the file
        $DateFormat,
        [Parameter(Mandatory, ParameterSetName = 'Request')]
        [hashtable]
        #The whole import request, see the example
        $Request
    )

    $Files = @($Path | ForEach-Object { Get-Item -LiteralPath $_ -ErrorAction Stop })
    if($PSCmdlet.ParameterSetName -eq 'Mapping'){
        $File = $Files[0]
        $Format = if($File.Extension -match 'xls'){ 'SPREADSHEET' }else{ 'CSV' }
        $Request = @{
            name             = if($Name){ $Name }else{ $File.Name }
            importOperations = @{ $ObjectTypeId = $Operation }
            files            = @(@{
                fileName       = $File.Name
                fileFormat     = $Format
                fileImportPage = @{ hasHeader = $true; columnMappings = @($ColumnMapping.Keys | ForEach-Object { @{ columnObjectTypeId = $ObjectTypeId; columnName = $_; propertyName = $ColumnMapping[$_] } }) }
            })
        }
        if($DateFormat){ $Request.dateFormat = $DateFormat }
    }

    if($PSCmdlet.ShouldProcess(($Files.Name -join ', '), 'Import')){
        Invoke-HubSpotRestMethod -Uri 'crm/imports/2026-09' -Method Post -Form ([ordered]@{ importRequest = $Request; files = $Files })
    }
}
