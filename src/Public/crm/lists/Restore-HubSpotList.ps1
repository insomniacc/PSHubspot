function Restore-HubSpotList {
    <#
    .SYNOPSIS
        Restores a deleted list
    .DESCRIPTION
        Restores a list deleted in the last 90 days.
    .EXAMPLE
        Restore-HubSpotList -ListId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId
    )

    process {
        if($PSCmdlet.ShouldProcess("list $ListId", 'Restore')){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/restore" -Method Put
        }
    }
}
