function Get-HubSpotSchema {
    <#
    .SYNOPSIS
        Retrieves custom object schemas
    .DESCRIPTION
        Returns every custom object schema in the account, or the given ones (read in one batch call).
    .OUTPUTS
        PSCustomObject. The schemas, including objectTypeId (e.g 2-123456) and fullyQualifiedName.
    .EXAMPLE
        Get-HubSpotSchema
    .EXAMPLE
        Get-HubSpotSchema -ObjectType 2-123456 -IncludeProperties -IncludeAssociations
    .EXAMPLE
        Get-HubSpotSchema -AppId 123456
        Returns the media object schemas of a media bridge app (the -Include switches don't apply)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('objectTypeId')]
        [string[]]
        #Object type IDs (e.g 2-123456) or fully qualified names, by default all schemas are returned
        $ObjectType,
        [Parameter()]
        [switch]
        #Includes the property definitions
        $IncludeProperties,
        [Parameter()]
        [switch]
        #Includes the association definitions
        $IncludeAssociations,
        [Parameter()]
        [switch]
        #Includes who created and changed the schema, and when
        $IncludeAuditMetadata,
        [Parameter()]
        [switch]
        #Returns archived schemas (without -ObjectType)
        $Archived,
        [Parameter()]
        [string]
        #A media bridge app's ID: returns the app's media object schemas instead (with the developer API key, see Set-HubSpotAuth)
        $AppId
    )

    process {
        if($AppId){
            if($ObjectType){
                foreach($Type in $ObjectType){ Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/schemas/$Type" -UseDeveloperApiKey }
            }else{
                (Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/schemas" -Query @{ archived = $Archived.IsPresent } -UseDeveloperApiKey).results
            }
            return
        }
        $Options = @{ includePropertyDefinitions = $IncludeProperties.IsPresent; includeAssociationDefinitions = $IncludeAssociations.IsPresent; includeAuditMetadata = $IncludeAuditMetadata.IsPresent }
        if($ObjectType){
            (Invoke-HubSpotRestMethod -Uri 'crm-object-schemas/2026-09/schemas/batch/read' -Method Post -Body ($Options + @{ inputs = @($ObjectType) })).results
        }else{
            if($Archived){ $Options.archived = $true }
            (Invoke-HubSpotRestMethod -Uri 'crm-object-schemas/2026-09/schemas' -Query $Options).results
        }
    }
}
