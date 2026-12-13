function Remove-HubSpotList {
    <#
    .SYNOPSIS
        Deletes a list
    .DESCRIPTION
        Deletes a list. It can be restored with Restore-HubSpotList for 90 days.
    .EXAMPLE
        Remove-HubSpotList -ListId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId
    )

    process {
        if($PSCmdlet.ShouldProcess("list $ListId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId" -Method Delete
        }
    }
}
