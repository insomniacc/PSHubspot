function Export-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Exports a HubDB table to a file
    .DESCRIPTION
        Saves a HubDB table's rows to a CSV, XLSX or XLS file. -Draft exports the draft instead of the published table.
    .OUTPUTS
        System.IO.FileInfo. The file.
    .EXAMPLE
        Export-HubSpotHubDbTable -Table products -Path ./products.csv
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The file to write
        $Path,
        [ValidateSet('CSV', 'XLSX', 'XLS')]
        [string]
        #The file's format
        $Format = 'CSV',
        [switch]
        #Exports the draft table
        $Draft
    )

    process {
        $File = $PSCmdlet.GetUnresolvedProviderPathFromPSPath($Path)
        Invoke-HubSpotWebRequest -Uri "cms/hubdb/2026-09/tables/$Table$(if($Draft){ '/draft' })/export?format=$Format" -OutFile $File
        Get-Item -LiteralPath $File
    }
}
