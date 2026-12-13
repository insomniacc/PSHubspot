function Set-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Updates a HubDB table's draft
    .DESCRIPTION
        Changes the given settings of a HubDB table's draft; publish them with Publish-HubSpotHubDbTable. -Columns replaces all the table's columns.
    .OUTPUTS
        PSCustomObject. The draft table.
    .EXAMPLE
        Set-HubSpotHubDbTable -Table products -Label 'Our products' -Properties @{ allowPublicApiAccess = $true }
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
        [string]
        #The table's label
        $Label,
        [hashtable[]]
        #The table's columns, replacing the current ones
        $Columns,
        [hashtable]
        #Other settings to change, e.g useForPages, allowPublicApiAccess, dynamicMetaTags
        $Properties
    )

    process {
        $Body = @{}
        if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
        if($Label){ $Body.label = $Label }
        if($Columns){ $Body.columns = $Columns }
        if($PSCmdlet.ShouldProcess("HubDB table $Table", 'Update draft')){
            Invoke-HubSpotRestMethod -Uri "cms/hubdb/2026-09/tables/$Table/draft" -Method Patch -Body $Body
        }
    }
}
