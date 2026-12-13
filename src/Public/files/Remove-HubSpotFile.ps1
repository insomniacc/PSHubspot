function Remove-HubSpotFile {
    <#
    .SYNOPSIS
        Deletes files from the file manager
    .DESCRIPTION
        Deletes files. -GDPR deletes them permanently, as required for a GDPR deletion request.
    .EXAMPLE
        Remove-HubSpotFile -Id 537536055520
    .EXAMPLE
        Get-HubSpotFile -FolderId 537541106935 | Remove-HubSpotFile -GDPR -Confirm:$false
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/files/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string[]]
        #The file IDs
        $Id,
        [Parameter()]
        [switch]
        #Deletes the files permanently
        $GDPR
    )

    process {
        foreach($FileId in $Id){
            if($PSCmdlet.ShouldProcess("file $FileId", $(if($GDPR){ 'GDPR delete' }else{ 'Delete' }))){
                Invoke-HubSpotRestMethod -Uri "files/2026-09/files/$FileId$(if($GDPR){ '/gdpr-delete' })" -Method Delete
            }
        }
    }
}
