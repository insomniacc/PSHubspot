function New-HubSpotMediaBridgeObjectDefinition {
    <#
    .SYNOPSIS
        Creates the media object types of a media bridge app
    .DESCRIPTION
        Creates an object type for each media type, which the app's media objects (videos, audio...) are then created as.
        Change their schemas with Set-HubSpotSchema -AppId and their properties with the *-HubSpotProperty commands' -AppId.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. createdObjects, with each new object type, its property groups and properties.
    .EXAMPLE
        New-HubSpotMediaBridgeObjectDefinition -AppId 123456 -MediaType VIDEO, AUDIO
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/schemas/create-object-type
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [ValidateSet('VIDEO', 'AUDIO', 'DOCUMENT', 'IMAGE', 'OTHER')]
        [string[]]
        #The media types to create object types for
        $MediaType
    )

    if($PSCmdlet.ShouldProcess("media bridge app $AppId", "Create $($MediaType -join ', ') object types")){
        Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/object-definitions" -Method Post -Body @{ mediaTypes = @($MediaType) } -UseDeveloperApiKey
    }
}
