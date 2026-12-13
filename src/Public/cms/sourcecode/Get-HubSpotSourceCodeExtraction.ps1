function Get-HubSpotSourceCodeExtraction {
    <#
    .SYNOPSIS
        Retrieves the status of a zip extraction
    .DESCRIPTION
        Returns the status of an extraction started with Expand-HubSpotSourceCodeArchive.
    .OUTPUTS
        PSCustomObject. status, startedAt and completedAt.
    .EXAMPLE
        Expand-HubSpotSourceCodeArchive -Path 'my-theme.zip' | Get-HubSpotSourceCodeExtraction
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/source-code/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The extraction task's ID
        $TaskId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "cms/source-code/2026-09/extract/async/tasks/$TaskId/status"
    }
}
