function Set-HubSpotAssociationLabel {
    <#
    .SYNOPSIS
        Renames a custom association label
    .DESCRIPTION
        Changes the label (and the inverse label of a paired label) of a USER_DEFINED association type.
        HubSpot requires the internal name the label was created with (New-HubSpotAssociationLabel -Name), the name itself cannot be changed.
    .EXAMPLE
        Set-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId 42 -Name 'decision_maker' -Label 'Key decision maker'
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
        [Parameter(Mandatory)]
        [string]
        #The internal name the label was created with. Without it HubSpot derives one from -Label and rejects the change.
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The new label
        $Label,
        [Parameter()]
        [string]
        #The new label for the other direction of a paired label
        $InverseLabel
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType to $ToObjectType type $AssociationTypeId", "Set association label '$Label'")){
            #? 'name' is not in the 2026-09 spec for this call, but HubSpot rejects the update without the original name
            $Body = @{ associationTypeId = $AssociationTypeId; name = $Name; label = $Label }
            if($InverseLabel){ $Body.inverseLabel = $InverseLabel }
            Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/$ObjectType/$ToObjectType/labels" -Method Put -Body $Body
        }
    }
}
