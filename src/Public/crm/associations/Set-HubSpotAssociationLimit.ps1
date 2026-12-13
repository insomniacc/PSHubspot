function Set-HubSpotAssociationLimit {
    <#
    .SYNOPSIS
        Sets the limit on how many records can be associated with one association type
    .DESCRIPTION
        Limits how many -ToObjectType records one -ObjectType record can be associated with using the association type, e.g one primary company per contact.
        -New creates the limit, without it an existing limit is updated.
    .OUTPUTS
        PSCustomObject. The limit.
    .EXAMPLE
        Set-HubSpotAssociationLimit -ObjectType contacts -ToObjectType companies -AssociationTypeId 42 -Category USER_DEFINED -MaxToObjectIds 3 -New
        Allows at most 3 companies per contact with association type 42
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are from, e.g contacts
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are to, e.g companies
        $ToObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('typeId')]
        [int]
        #The association type ID, from Get-HubSpotAssociationLabel
        $AssociationTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateSet('HUBSPOT_DEFINED', 'USER_DEFINED', 'INTEGRATOR_DEFINED', 'WORK')]
        [string]
        #The category of the association type
        $Category,
        [Parameter(Mandatory)]
        [int]
        #The most records one record can be associated with
        $MaxToObjectIds,
        [Parameter()]
        [switch]
        #Creates the limit rather than updating an existing one
        $New
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType to $ToObjectType type $AssociationTypeId", "Limit to $MaxToObjectIds")){
            $Body = @{ inputs = @(@{ category = $Category; typeId = $AssociationTypeId; maxToObjectIds = $MaxToObjectIds }) }
            (Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/definitions/configurations/$ObjectType/$ToObjectType/batch/$(if($New){ 'create' }else{ 'update' })" -Method Post -Body $Body).results
        }
    }
}
