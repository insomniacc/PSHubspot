function Get-HubSpotImportError {
    <#
    .SYNOPSIS
        Retrieves the rows an import could not import
    .DESCRIPTION
        Returns an import's errors, optionally with the error message and the row's data.
    .OUTPUTS
        PSCustomObject. Errors with errorType, invalidValue, knownColumnNumber, objectTypeId and, when asked for, errorMessage and sourceData.
    .EXAMPLE
        Get-HubSpotImportError -ImportId 123 -IncludeErrorMessage -IncludeRowData
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The import's ID
        $ImportId,
        [Parameter()]
        [switch]
        #Includes the error message
        $IncludeErrorMessage,
        [Parameter()]
        [switch]
        #Includes the data of the row that failed
        $IncludeRowData,
        [Parameter()]
        [int]
        #The maximum number of errors to return
        $Limit = 0
    )

    process {
        $Query = @{ limit = 100; includeErrorMessage = $IncludeErrorMessage.IsPresent; includeRowData = $IncludeRowData.IsPresent }
        Invoke-HubSpotRestMethod -Uri "crm/imports/2026-09/$ImportId/errors" -Query $Query -Paginate -Limit $Limit
    }
}
