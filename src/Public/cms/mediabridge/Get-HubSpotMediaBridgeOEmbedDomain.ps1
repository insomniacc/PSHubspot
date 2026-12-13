function Get-HubSpotMediaBridgeOEmbedDomain {
    <#
    .SYNOPSIS
        Retrieves a media bridge app's oEmbed domains
    .DESCRIPTION
        Returns the oEmbed domains of the app, or one domain by ID.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. id, appId, portalId (-1 for all accounts), endpoints (schemes, url, discovery), createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotMediaBridgeOEmbedDomain -AppId 123456
    .EXAMPLE
        Get-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Id 158714075
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/get-oembed-domain
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The oEmbed domain ID, by default all domains are returned
        $Id,
        [Parameter()]
        [string]
        #Returns the domains of this HubSpot account only
        $PortalId
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/oembed-domains/$Id" -UseDeveloperApiKey
        }else{
            (Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/oembed-domains" -Query @{ domainPortalId = $PortalId } -UseDeveloperApiKey).results
        }
    }
}
