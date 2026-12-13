function Remove-HubSpotMediaBridgeOEmbedDomain {
    <#
    .SYNOPSIS
        Removes an oEmbed domain from a media bridge app
    .DESCRIPTION
        Deletes an oEmbed domain of the app.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Id 158714075
    .EXAMPLE
        Get-HubSpotMediaBridgeOEmbedDomain -AppId 123456 | Remove-HubSpotMediaBridgeOEmbedDomain -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/delete-oembed-domain
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The oEmbed domain ID
        $Id,
        [Parameter()]
        [string]
        #The HubSpot account the domain is limited to
        $PortalId
    )

    process {
        if($PSCmdlet.ShouldProcess("media bridge app $AppId oEmbed domain $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/oembed-domains" -Method Delete -Query @{ id = $Id; domainPortalId = $PortalId } -UseDeveloperApiKey
        }
    }
}
