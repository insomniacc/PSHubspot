function Remove-HubSpotSchemaAssociation {
    <#
    .SYNOPSIS
        Removes an association definition from a custom object
    .DESCRIPTION
        Deletes an association definition, so records of the two object types can no longer be associated through it.
    .EXAMPLE
        Remove-HubSpotSchemaAssociation -ObjectType 2-123456 -AssociationId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID (e.g 2-123456) or fully qualified name of the custom object
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The association definition ID, from Get-HubSpotSchema -IncludeAssociations or New-HubSpotSchemaAssociation
        $AssociationId,
        [Parameter()]
        [string]
        #A media bridge app's ID: the object type is one of the app's media objects (uses the developer API key, see Set-HubSpotAuth)
        $AppId
    )

    process {
        if($PSCmdlet.ShouldProcess($ObjectType, "Remove association definition $AssociationId")){
            $Uri = if($AppId){ "media-bridge/2026-09/$AppId/schemas/$ObjectType/associations/$AssociationId" }else{ "crm-object-schemas/2026-09/schemas/$ObjectType/associations/$AssociationId" }
            Invoke-HubSpotRestMethod -Uri $Uri -Method Delete -UseDeveloperApiKey:([bool]$AppId)
        }
    }
}
