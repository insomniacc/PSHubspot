function Stop-HubSpotImport {
    <#
    .SYNOPSIS
        Cancels an import
    .DESCRIPTION
        Cancels an import that is still running.
    .OUTPUTS
        PSCustomObject. The cancellation's status.
    .EXAMPLE
        Stop-HubSpotImport -ImportId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/imports/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The import's ID
        $ImportId
    )

    process {
        if($PSCmdlet.ShouldProcess("import $ImportId", 'Cancel')){
            Invoke-HubSpotRestMethod -Uri "crm/imports/2026-09/$ImportId/cancel" -Method Post
        }
    }
}
