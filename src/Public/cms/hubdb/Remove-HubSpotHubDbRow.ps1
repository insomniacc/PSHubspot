function Remove-HubSpotHubDbRow {
    <#
    .SYNOPSIS
        Deletes rows from a HubDB table's draft
    .DESCRIPTION
        Permanently deletes rows from a HubDB table's draft; publish the table to remove them from the published table. Several rows are deleted in one batch call.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotHubDbRow -Table products -Draft -Filter @{ price__lt = 1 } | Remove-HubSpotHubDbRow -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The rows' IDs
        $RowId
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $RowId | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if(-not $Ids.Count -or -not $PSCmdlet.ShouldProcess("HubDB table $Table", "Delete $($Ids.Count) rows")){ return }
        $Uri = "cms/hubdb/2026-09/tables/$Table/rows"
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "$Uri/$($Ids[0])/draft" -Method Delete
        }else{
            for($Index = 0; $Index -lt $Ids.Count; $Index += 100){
                Invoke-HubSpotRestMethod -Uri "$Uri/draft/batch/purge" -Method Post -Body @{ inputs = $Ids.GetRange($Index, [Math]::Min(100, $Ids.Count - $Index)).ToArray() }
            }
        }
    }
}
