function Get-HubSpotLimit {
    <#
    .SYNOPSIS
        Retrieves the account's CRM limits and usage
    .DESCRIPTION
        Returns a CRM limit and how much of it is used: records, pipelines, custom properties, custom object types, calculated properties,
        association labels, or records near or at their association limit.
        For AssociationRecords, give -FromObjectTypeId to see the object types it reaches the limit with, and -ToObjectTypeId too for samples of records.
    .OUTPUTS
        PSCustomObject. The limit and usage.
    .EXAMPLE
        (Get-HubSpotLimit -Type Records).hubspotDefinedObjectTypes | Format-Table singularLabel, usage, limit
    .EXAMPLE
        Get-HubSpotLimit -Type AssociationRecords -FromObjectTypeId 0-1 -ToObjectTypeId 0-2
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/limits-tracking/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('Records', 'Pipelines', 'CustomProperties', 'CustomObjectTypes', 'CalculatedProperties', 'AssociationLabels', 'AssociationRecords')]
        [string]
        #The limit to return
        $Type,
        [Parameter()]
        [string]
        #For association limits, the object type ID they start from, e.g 0-1
        $FromObjectTypeId,
        [Parameter()]
        [string]
        #For association limits, the object type ID they go to, e.g 0-2
        $ToObjectTypeId
    )

    $Query = @{}
    $Path = switch($Type){
        'Records' { 'records' }
        'Pipelines' { 'pipelines' }
        'CustomProperties' { 'custom-properties' }
        'CustomObjectTypes' { 'custom-object-types' }
        'CalculatedProperties' { 'calculated-properties' }
        'AssociationLabels' { 'associations/labels'; $Query = @{ fromObjectTypeId = $FromObjectTypeId; toObjectTypeId = $ToObjectTypeId } }
        'AssociationRecords' {
            if(-not $FromObjectTypeId){ 'associations/records/from' }
            elseif(-not $ToObjectTypeId){ "associations/records/$FromObjectTypeId/to" }
            else{ "associations/records/$FromObjectTypeId/$ToObjectTypeId" }
        }
    }
    $Response = Invoke-HubSpotRestMethod -Uri "crm/limits/2026-09/$Path" -Query $Query
    if($Response.PSObject.Properties['results']){ $Response.results }else{ $Response }
}
