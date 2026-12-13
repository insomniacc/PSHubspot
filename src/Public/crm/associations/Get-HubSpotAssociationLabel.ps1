function Get-HubSpotAssociationLabel {
    <#
    .SYNOPSIS
        Retrieves the association types (labels) between two object types
    .DESCRIPTION
        Returns HubSpot defined and custom association types from one object type to another. The typeId and category are used by New-HubSpotAssociation.
    .OUTPUTS
        PSCustomObject. category, typeId and label (empty for the default, unlabelled type).
    .EXAMPLE
        Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associations-schema/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are from, e.g contacts
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are to, e.g companies
        $ToObjectType
    )

    (Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/$ObjectType/$ToObjectType/labels").results
}
