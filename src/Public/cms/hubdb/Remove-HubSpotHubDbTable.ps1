function Remove-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Archives a HubDB table, or deletes one of its versions
    .DESCRIPTION
        Archives a HubDB table (archived tables are listed with Get-HubSpotHubDbTable -Archived). With -VersionId, deletes that version of the table instead.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotHubDbTable -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table,
        [string]
        #The version to delete, instead of archiving the table
        $VersionId
    )

    process {
        if($VersionId){
            if($PSCmdlet.ShouldProcess("HubDB table $Table version $VersionId", 'Delete')){
                Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/versions/$VersionId" -Method Delete
            }
        }elseif($PSCmdlet.ShouldProcess("HubDB table $Table", 'Archive')){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table" -Method Delete
        }
    }
}
