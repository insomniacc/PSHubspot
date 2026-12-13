function Get-HubSpotAssociationLimit {
    <#
    .SYNOPSIS
        Retrieves the limits set on how many records can be associated
    .DESCRIPTION
        Returns the configured limits (maximum associated records per association type) for every object type pair, or for one pair.
    .OUTPUTS
        PSCustomObject. category, typeId, userEnforcedMaxToObjectIds and label for each limit.
    .EXAMPLE
        Get-HubSpotAssociationLimit
    .EXAMPLE
        Get-HubSpotAssociationLimit -ObjectType contacts -ToObjectType companies
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'All')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Pair')]
        [string]
        #The object type the associations are from, e.g contacts
        $ObjectType,
        [Parameter(Mandatory, ParameterSetName = 'Pair')]
        [string]
        #The object type the associations are to, e.g companies
        $ToObjectType
    )

    $Path = if($PSCmdlet.ParameterSetName -eq 'Pair'){ "$ObjectType/$ToObjectType" }else{ 'all' }
    (Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/definitions/configurations/$Path").results
}
