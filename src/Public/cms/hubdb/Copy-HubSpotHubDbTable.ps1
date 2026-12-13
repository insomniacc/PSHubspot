function Copy-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Clones a HubDB table
    .DESCRIPTION
        Creates a new draft table from a table's draft, optionally with its rows.
    .OUTPUTS
        PSCustomObject. The new table.
    .EXAMPLE
        Copy-HubSpotHubDbTable -Table products -NewName products_2027 -NewLabel 'Products 2027' -CopyRows
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The table's ID or name
        $Table,
        [Parameter(Mandatory)]
        [string]
        #The new table's name
        $NewName,
        [string]
        #The new table's label
        $NewLabel,
        [switch]
        #Copies the table's rows too
        $CopyRows
    )

    process {
        $Body = @{ newName = $NewName; copyRows = [bool]$CopyRows; isHubspotDefined = $false }
        if($NewLabel){ $Body.newLabel = $NewLabel }
        if($PSCmdlet.ShouldProcess("HubDB table $Table", "Clone to $NewName")){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/draft/clone" -Method Post -Body $Body
        }
    }
}
