function Set-HubSpotObjectTag {
    <#
    .SYNOPSIS
        Updates a record tag
    .DESCRIPTION
        Updates the given settings of a tag, the others are kept. -Description '' clears the description.
        -Replace replaces every setting instead: -Name, -Color and -FilterBranch are then required, and settings left out are cleared.
    .OUTPUTS
        PSCustomObject. The updated tag.
    .EXAMPLE
        Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -Name 'Huge deal' -Color BLUE
    .EXAMPLE
        Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -PipelineId @()
    .EXAMPLE
        $Tag = Get-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12
        Set-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12 -Name $Tag.name -Color $Tag.color -FilterBranch $Tag.filterBranch -Replace
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The tag's ID
        $TagId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The tag's name
        $Name,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The tag's color
        $Color,
        [Parameter(ValueFromPipelineByPropertyName)]
        [object]
        #The filters records must match to show the tag
        $FilterBranch,
        [Parameter(ValueFromPipelineByPropertyName)]
        [AllowEmptyString()]
        [string]
        #The tag's description, '' clears it
        $Description,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('filterPipelineIds')]
        [AllowEmptyCollection()]
        [string[]]
        #Only shows the tag on records in these pipelines, @() for all pipelines
        $PipelineId,
        [Parameter()]
        [switch]
        #Replaces every setting (PUT) instead of updating the given ones
        $Replace
    )

    process {
        $Body = @{}
        if($Name){ $Body.name = $Name }
        if($Color){ $Body.color = $Color }
        if($FilterBranch){ $Body.filterBranch = $FilterBranch }
        if($PSBoundParameters.ContainsKey('Description')){ $Body.description = if($Description){ $Description }else{ $null } }
        if($PSBoundParameters.ContainsKey('PipelineId') -or $Replace){ $Body.filterPipelineIds = @($PipelineId | Where-Object { $_ }) }
        if($PSCmdlet.ShouldProcess("tag $TagId", $(if($Replace){ 'Replace' }else{ 'Update' }))){
            Invoke-HubSpotRestMethod -Uri "crm/object-tags/2026-09/$ObjectTypeId/$TagId" -Method $(if($Replace){ 'Put' }else{ 'Patch' }) -Body $Body
        }
    }
}
