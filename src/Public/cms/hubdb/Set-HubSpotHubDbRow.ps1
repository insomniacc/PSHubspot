function Set-HubSpotHubDbRow {
    <#
    .SYNOPSIS
        Updates rows in a HubDB table's draft
    .DESCRIPTION
        Changes the given values of a row in a HubDB table's draft; publish them with Publish-HubSpotHubDbTable. -Replace replaces the whole row, clearing values that aren't given.
        Several rows can be piped in with -InputObject (each with id and values), they are updated in one batch call.
    .OUTPUTS
        PSCustomObject. The rows.
    .EXAMPLE
        Set-HubSpotHubDbRow -Table products -RowId 537513035985 -Values @{ price = 12 }
    .EXAMPLE
        Get-HubSpotHubDbRow -Table products -Draft | ForEach-Object { @{ id = $_.id; values = @{ price = $_.values.price * 1.1 } } } | Set-HubSpotHubDbRow -Table products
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
        [string]
        #The row's ID
        $RowId,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [hashtable]
        #The values to set by column name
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
        #Whole updates, each with id and values
        $InputObject,
        [switch]
        #Replaces the whole rows instead of changing the given values
        $Replace
    )

    begin {
        $Rows = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Rows.Add($_) }
        }else{
            $Row = @{ id = $RowId; values = $Values }
            if($Name){ $Row.name = $Name }
            if($Path){ $Row.path = $Path }
            $Rows.Add($Row)
        }
    }

    end {
        if(-not $Rows.Count -or -not $PSCmdlet.ShouldProcess("HubDB table $Table", "$(if($Replace){ 'Replace' }else{ 'Update' }) $($Rows.Count) rows")){ return }
        $Uri = "cms/hubdb/2026-09/tables/$Table/rows"
        if($Rows.Count -eq 1){
            $Row = $Rows[0].Clone()
            $Id = $Row.id; $Row.Remove('id')
            Invoke-HubSpotRestMethod -Uri "$Uri/$Id/draft" -Method $(if($Replace){ 'Put' }else{ 'Patch' }) -Body $Row
        }else{
            for($Index = 0; $Index -lt $Rows.Count; $Index += 100){
                $Body = @{ inputs = $Rows.GetRange($Index, [Math]::Min(100, $Rows.Count - $Index)).ToArray() }
                (Invoke-HubSpotRestMethod -Uri "$Uri/draft/batch/$(if($Replace){ 'replace' }else{ 'update' })" -Method Post -Body $Body).results
            }
        }
    }
}
