function New-HubSpotSchemaAssociation {
    <#
    .SYNOPSIS
        Allows a custom object to be associated with another object type
    .DESCRIPTION
        Creates an association definition from a custom object to another object type, so their records can be associated.
    .OUTPUTS
        PSCustomObject. The association definition, including its id.
    .EXAMPLE
        New-HubSpotSchemaAssociation -ObjectTypeId 2-123456 -ToObjectTypeId 0-3
        Allows the custom object to be associated with deals
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The custom object's type ID, e.g 2-123456
        $ObjectTypeId,
        [Parameter(Mandatory)]
        [string]
        #The object type ID to associate with, e.g 0-1 for contacts
        $ToObjectTypeId,
        [Parameter()]
        [string]
        #A name for the association definition
        $Name,
        [Parameter()]
        [string]
        #A media bridge app's ID: the object type is one of the app's media objects (uses the developer API key, see Set-HubSpotAuth)
        $AppId
    )

    process {
        if($PSCmdlet.ShouldProcess($ObjectTypeId, "Allow associations with $ToObjectTypeId")){
            $Body = @{ fromObjectTypeId = $ObjectTypeId; toObjectTypeId = $ToObjectTypeId }
            if($Name){ $Body.name = $Name }
            $Uri = if($AppId){ "media-bridge/2026-09/$AppId/schemas/$ObjectTypeId/associations" }else{ "crm-object-schemas/2026-09/schemas/$ObjectTypeId/associations" }
            Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Body $Body -UseDeveloperApiKey:([bool]$AppId)
        }
    }
}
