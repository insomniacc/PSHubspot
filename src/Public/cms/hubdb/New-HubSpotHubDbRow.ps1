function New-HubSpotHubDbRow {
    <#
    .SYNOPSIS
        Adds rows to a HubDB table's draft
    .DESCRIPTION
        Adds a row to a HubDB table's draft; publish it with Publish-HubSpotHubDbTable.
        Several rows can be piped in with -InputObject (each with values, and optionally name, path, childTableId, displayIndex), they are created in one batch call.
    .OUTPUTS
        PSCustomObject. The rows.
    .EXAMPLE
        New-HubSpotHubDbRow -Table products -Values @{ title = 'Widget'; price = 10 }
    .EXAMPLE
        Import-Csv ./products.csv | ForEach-Object { @{ values = @{ title = $_.Title; price = [double]$_.Price } } } | New-HubSpotHubDbRow -Table products
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [hashtable]
        #The row's values by column name
        $Values,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The row's hs_name, the title of its dynamic page
        $Name,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The row's hs_path, the slug of its dynamic page
        $Path,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Whole rows, each with values
        $InputObject
    )

    begin {
        $Rows = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Rows.Add($_) }
        }else{
            $Row = @{ values = $Values }
            if($Name){ $Row.name = $Name }
            if($Path){ $Row.path = $Path }
            $Rows.Add($Row)
        }
    }

    end {
        if(-not $Rows.Count -or -not $PSCmdlet.ShouldProcess("HubDB table $Table", "Add $($Rows.Count) rows")){ return }
        if($Rows.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/rows" -Method Post -Body $Rows[0]
        }else{
            for($Index = 0; $Index -lt $Rows.Count; $Index += 100){
                $Body = @{ inputs = $Rows.GetRange($Index, [Math]::Min(100, $Rows.Count - $Index)).ToArray() }
                (Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/rows/draft/batch/create" -Method Post -Body $Body).results
            }
        }
    }
}
