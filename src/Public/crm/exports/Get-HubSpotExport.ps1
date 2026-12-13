function Get-HubSpotExport {
    <#
    .SYNOPSIS
        Retrieves an export, or its status and download URL
    .DESCRIPTION
        Returns an export's details, or with -Status its progress (PENDING, PROCESSING, COMPLETE or CANCELED) and, once complete, the file's URL in result.
    .OUTPUTS
        PSCustomObject. The export, or its status.
    .EXAMPLE
        Get-HubSpotExport -ExportId 123 -Status
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/exports/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The export's ID, as returned by Start-HubSpotExport
        $ExportId,
        [Parameter()]
        [switch]
        #Returns the export's status and download URL instead
        $Status
    )

    process {
        if($Status){
            Invoke-HubSpotRestMethod -Uri "crm/exports/2026-09/export/async/tasks/$ExportId/status"
        }else{
            Invoke-HubSpotRestMethod -Uri "crm/exports/2026-09/export/$ExportId"
        }
    }
}
