function Copy-HubSpotHubDbRow {
    <#
    .SYNOPSIS
        Clones rows in a HubDB table's draft
    .DESCRIPTION
        Adds copies of rows to a HubDB table's draft. Several rows are cloned in one batch call.
    .OUTPUTS
        PSCustomObject. The new rows.
    .EXAMPLE
        Copy-HubSpotHubDbRow -Table products -RowId 537513035985 -Name 'Widget (copy)'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The rows' IDs
        $RowId,
        [string]
        #The copies' hs_name
        $Name
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $RowId | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if(-not $Ids.Count -or -not $PSCmdlet.ShouldProcess("HubDB table $Table", "Clone $($Ids.Count) rows")){ return }
        $Uri = "cms/hubdb/2026-09/tables/$Table/rows"
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "$Uri/$($Ids[0])/draft/clone" -Method Post -Query @{ name = $Name }
        }else{
            for($Index = 0; $Index -lt $Ids.Count; $Index += 100){
                $Inputs = @($Ids.GetRange($Index, [Math]::Min(100, $Ids.Count - $Index)) | ForEach-Object { if($Name){ @{ id = $_; name = $Name } }else{ @{ id = $_ } } })
                (Invoke-HubSpotRestMethod -Uri "$Uri/draft/batch/clone" -Method Post -Body @{ inputs = $Inputs }).results
            }
        }
    }
}
