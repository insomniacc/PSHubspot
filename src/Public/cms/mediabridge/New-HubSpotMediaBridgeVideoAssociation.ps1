function New-HubSpotMediaBridgeVideoAssociation {
    <#
    .SYNOPSIS
        Creates the video association definition of a media bridge app
    .DESCRIPTION
        Defines how the app's video media objects are associated with other objects. The app needs a VIDEO object type first (New-HubSpotMediaBridgeObjectDefinition).
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The association definition.
    .EXAMPLE
        New-HubSpotMediaBridgeVideoAssociation -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/schemas/create-video-association-definition
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    if($PSCmdlet.ShouldProcess("media bridge app $AppId", 'Create video association definition')){
        Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/video-association-definition" -Method Post -UseDeveloperApiKey
    }
}
