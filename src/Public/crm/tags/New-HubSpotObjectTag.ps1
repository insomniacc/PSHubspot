function New-HubSpotObjectTag {
    <#
    .SYNOPSIS
        Creates a record tag
    .DESCRIPTION
        Creates a tag for an object type, shown on records that match -FilterBranch (in the format used by New-HubSpotList).
    .OUTPUTS
        PSCustomObject. The new tag.
    .EXAMPLE
        $Filter = @{
            filterBranchType = 'OR'; filterBranchOperator = 'OR'; filters = @()
            filterBranches = @(@{ filterBranchType = 'AND'; filterBranchOperator = 'AND'; filterBranches = @()
                filters = @(@{ filterType = 'PROPERTY'; property = 'amount'; operation = @{ operationType = 'NUMBER'; operator = 'IS_GREATER_THAN'; value = 100000 } }) })
        }
        New-HubSpotObjectTag -ObjectTypeId 0-3 -Name 'Big deal' -Color 'ORANGE' -FilterBranch $Filter
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals
        $ObjectTypeId,
        [Parameter(Mandatory)]
        [string]
        #The tag's name
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The tag's color
        $Color,
        [Parameter(Mandatory)]
        [hashtable]
        #The filters records must match to show the tag
        $FilterBranch,
        [Parameter()]
        [string]
        #The tag's description
        $Description,
        [Parameter()]
        [int]
        #The tag's position among the object type's tags
        $DisplayOrder = 0,
        [Parameter()]
        [string[]]
        #Only shows the tag on records in these pipelines
        $PipelineId = @()
    )

    if($PSCmdlet.ShouldProcess($Name, 'Create tag')){
        $Body = @{ name = $Name; color = $Color; filterBranch = $FilterBranch; displayOrder = $DisplayOrder; filterPipelineIds = @($PipelineId) }
        if($Description){ $Body.description = $Description }
        Invoke-HubSpotRestMethod -Uri "crm/object-tags/2026-09/$ObjectTypeId" -Method Post -Body $Body
    }
}
