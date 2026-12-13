function Reset-HubSpotHubDbTableDraft {
    <#
    .SYNOPSIS
        Discards a HubDB table's draft changes
    .DESCRIPTION
        Replaces a HubDB table's draft, with its rows, with the published table.
    .OUTPUTS
        PSCustomObject. The draft table.
    .EXAMPLE
        Reset-HubSpotHubDbTableDraft -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table
    )

    process {
        if($PSCmdlet.ShouldProcess("HubDB table $Table", 'Discard draft changes')){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/draft/reset" -Method Post
        }
    }
}
