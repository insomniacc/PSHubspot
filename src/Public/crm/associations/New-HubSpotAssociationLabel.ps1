function New-HubSpotAssociationLabel {
    <#
    .SYNOPSIS
        Creates a custom association label between two object types
    .DESCRIPTION
        Creates a USER_DEFINED association type. With -InverseLabel the label differs by direction (e.g Manager / Employee), otherwise it is the same both ways.
    .OUTPUTS
        PSCustomObject. The association types created (one per direction for a paired label).
    .EXAMPLE
        New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -Name 'decision_maker' -Label 'Decision maker'
    .EXAMPLE
        New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType contacts -Name 'manager' -Label 'Manager' -InverseLabel 'Employee'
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
        [Parameter(Mandatory)]
        [string]
        #The internal name of the label
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter()]
        [string]
        #The label for the other direction, for a paired label
        $InverseLabel
    )

    if($PSCmdlet.ShouldProcess("$ObjectType to $ToObjectType", "Create association label '$Label'")){
        $Body = @{ name = $Name; label = $Label }
        if($InverseLabel){ $Body.inverseLabel = $InverseLabel }
        (Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/$ObjectType/$ToObjectType/labels" -Method Post -Body $Body).results
    }
}
