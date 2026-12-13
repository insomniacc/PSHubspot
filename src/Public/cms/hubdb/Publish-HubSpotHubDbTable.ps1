function Publish-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Publishes a HubDB table's draft
    .DESCRIPTION
        Publishes a HubDB table's draft, with its rows, so pages and the published APIs use it.
    .OUTPUTS
        PSCustomObject. The published table.
    .EXAMPLE
        Publish-HubSpotHubDbTable -Table products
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
        if($PSCmdlet.ShouldProcess("HubDB table $Table", 'Publish')){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/draft/publish" -Method Post
        }
    }
}
