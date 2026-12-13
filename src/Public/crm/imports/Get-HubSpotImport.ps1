function Get-HubSpotImport {
    <#
    .SYNOPSIS
        Retrieves imports
    .DESCRIPTION
        Returns the account's imports, newest first, or one import.
    .OUTPUTS
        PSCustomObject. Imports with id, importName, state (STARTED, PROCESSING, DONE, FAILED, CANCELED, DEFERRED, REVERTED) and metadata.counters.
    .EXAMPLE
        Get-HubSpotImport -Limit 10
    .EXAMPLE
        (Get-HubSpotImport -ImportId 123).metadata.counters
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The import's ID
        $ImportId,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of imports to return
        $Limit = 0
    )

    process {
        if($ImportId){
            Invoke-HubSpotRestMethod -Uri "crm/imports/2026-09/$ImportId"
        }else{
            Invoke-HubSpotRestMethod -Uri 'crm/imports/2026-09' -Query @{ limit = 100 } -Paginate -Limit $Limit
        }
    }
}
