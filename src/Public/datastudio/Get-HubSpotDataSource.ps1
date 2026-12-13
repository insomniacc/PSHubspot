function Get-HubSpotDataSource {
    <#
    .SYNOPSIS
        Retrieves Data Studio data sources
    .DESCRIPTION
        Returns data sources by ID, with their columns and the status of their last ingestion.
    .OUTPUTS
        PSCustomObject. datasourceId, datasourceName, datasourceType (FILE or JSON), lastIngestionStatus (IN_PROGRESS, SUCCESSFUL or FAILED), columns and createdAt.
    .EXAMPLE
        Get-HubSpotDataSource -Id 145431997
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/data-studio/datasource-ingestion/get-datasource
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('datasourceId')]
        [string[]]
        #The data source IDs
        $Id
    )

    process {
        foreach($SourceId in $Id){ Invoke-HubSpotRestMethod -Uri "data-studio/data-source/2026-09/$SourceId" }
    }
}
