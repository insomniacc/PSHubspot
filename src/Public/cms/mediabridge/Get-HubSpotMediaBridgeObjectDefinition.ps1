function Get-HubSpotMediaBridgeObjectDefinition {
    <#
    .SYNOPSIS
        Retrieves the object type of a media bridge app's media type
    .DESCRIPTION
        Returns the object type the app's media objects of a media type are created as, e.g to create media objects with New-HubSpotObject.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. objectTypeId (e.g 1-123456, the -ObjectType of the property and schema commands' -AppId) and objectTypeName.
    .EXAMPLE
        Get-HubSpotMediaBridgeObjectDefinition -AppId 123456 -MediaType VIDEO
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/get-object-types
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [ValidateSet('VIDEO', 'AUDIO', 'DOCUMENT', 'IMAGE', 'OTHER')]
        [string]
        #The media type
        $MediaType,
        [Parameter()]
        [switch]
        #Returns the full definition
        $IncludeFullDefinition
    )

    Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/object-definitions/$MediaType" -Query @{ includeFullDefinition = $IncludeFullDefinition.IsPresent } -UseDeveloperApiKey
}
