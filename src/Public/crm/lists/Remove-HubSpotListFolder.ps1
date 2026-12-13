function Remove-HubSpotListFolder {
    <#
    .SYNOPSIS
        Deletes a list folder
    .DESCRIPTION
        Deletes an empty list folder.
    .EXAMPLE
        Remove-HubSpotListFolder -FolderId 3
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The folder's ID
        $FolderId
    )

    process {
        if($PSCmdlet.ShouldProcess("list folder $FolderId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/folders/$FolderId" -Method Delete
        }
    }
}
