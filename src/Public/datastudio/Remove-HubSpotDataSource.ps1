function Remove-HubSpotDataSource {
    <#
    .SYNOPSIS
        Deletes a Data Studio data source
    .DESCRIPTION
        Deletes a data source and frees its name. A data source used by a dataset can't be deleted: remove it from its datasets first.
    .EXAMPLE
        Remove-HubSpotDataSource -Id 145431997
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/delete-datasource
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('datasourceId')]
        [string]
        #The data source ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("data source $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$Id" -Method Delete
        }
    }
}
