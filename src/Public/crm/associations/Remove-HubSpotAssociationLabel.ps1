function Remove-HubSpotAssociationLabel {
    <#
    .SYNOPSIS
        Deletes a custom association label
    .DESCRIPTION
        Deletes a USER_DEFINED association type. Associations using it must be removed first.
    .EXAMPLE
        Remove-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId 42
    .EXAMPLE
        Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies | Where-Object label -eq 'Decision maker' | Remove-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies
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
        #The association type ID, from Get-HubSpotAssociationLabel
        $AssociationTypeId
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType to $ToObjectType type $AssociationTypeId", 'Delete association label')){
            Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/$ObjectType/$ToObjectType/labels/$AssociationTypeId" -Method Delete
        }
    }
}
