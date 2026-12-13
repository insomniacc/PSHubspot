function New-HubSpotHubDbTable {
    <#
    .SYNOPSIS
        Creates a HubDB table
    .DESCRIPTION
        Creates a draft HubDB table; publish it with Publish-HubSpotHubDbTable.
        Each column needs id, name, label, type (e.g TEXT, NUMBER, SELECT, DATE, FOREIGN_ID) and options (choices for SELECT and MULTISELECT columns, otherwise empty).
    .OUTPUTS
        PSCustomObject. The table.
    .EXAMPLE
        $Columns = @{ id = 1; name = 'title'; label = 'Title'; type = 'TEXT'; options = @() }, @{ id = 2; name = 'price'; label = 'Price'; type = 'NUMBER'; options = @() }
        New-HubSpotHubDbTable -Name products -Label 'Products' -Columns $Columns
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/hubdb/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The table's name, used in the API and HubL
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The table's label
        $Label,
        [hashtable[]]
        #The table's columns
        $Columns = @(),
        [switch]
        #Lets the table be used for dynamic pages
        $UseForPages,
        [switch]
        #Lets anyone read the table without authentication
        $AllowPublicApiAccess,
        [switch]
        #Lets child tables be created
        $AllowChildTables,
        [switch]
        #Creates multi-level dynamic pages from child tables
        $EnableChildTablePages,
        [hashtable]
        #Dynamic page metadata fields and the column IDs they come from
        $DynamicMetaTags = @{}
    )

    $Body = @{
        name = $Name; label = $Label; columns = $Columns; dynamicMetaTags = $DynamicMetaTags
        useForPages = [bool]$UseForPages; allowPublicApiAccess = [bool]$AllowPublicApiAccess; allowChildTables = [bool]$AllowChildTables; enableChildTablePages = [bool]$EnableChildTablePages
    }
    if($PSCmdlet.ShouldProcess($Name, 'Create HubDB table')){
        Invoke-HubSpotRestMethod -Uri 'cms/hubdb/2026-09/tables' -Method Post -Body $Body
    }
}
