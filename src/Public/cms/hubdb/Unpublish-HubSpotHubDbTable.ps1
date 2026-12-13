function Unpublish-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Unpublishes a HubDB table
    .DESCRIPTION
        Unpublishes a HubDB table: its draft is kept.
    .OUTPUTS
        PSCustomObject. The table.
    .EXAMPLE
        Unpublish-HubSpotHubDbTable -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table
    )

    process {
        if($PSCmdlet.ShouldProcess("HubDB table $Table", 'Unpublish')){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/unpublish" -Method Post
        }
    }
}
