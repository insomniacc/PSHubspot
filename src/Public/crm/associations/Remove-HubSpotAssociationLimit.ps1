function Remove-HubSpotAssociationLimit {
    <#
    .SYNOPSIS
        Removes the limit on how many records can be associated with one association type
    .EXAMPLE
        Remove-HubSpotAssociationLimit -ObjectType contacts -ToObjectType companies -AssociationTypeId 42 -Category USER_DEFINED
    .DESCRIPTION
        Removes a limit set with Set-HubSpotAssociationLimit, so any number of records can be associated again.
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        #The association type ID
        $AssociationTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateSet('HUBSPOT_DEFINED', 'USER_DEFINED', 'INTEGRATOR_DEFINED', 'WORK')]
        [string]
        #The category of the association type
        $Category
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType to $ToObjectType type $AssociationTypeId", 'Remove association limit')){
            $null = Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/definitions/configurations/$ObjectType/$ToObjectType/batch/purge" -Method Post -Body @{ inputs = @(@{ category = $Category; typeId = $AssociationTypeId }) }
        }
    }
}
