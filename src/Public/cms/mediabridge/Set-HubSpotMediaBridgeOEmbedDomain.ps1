function Set-HubSpotMediaBridgeOEmbedDomain {
    <#
    .SYNOPSIS
        Updates an oEmbed domain of a media bridge app
    .DESCRIPTION
        Replaces the schemes, URL and discovery setting of an oEmbed domain.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The updated oEmbed domain.
    .EXAMPLE
        Set-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Id 158714075 -Scheme 'https://media.example.com/v/*' -Url 'https://media.example.com/oembed' -Discovery
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/update-oembed-domain
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The oEmbed domain ID
        $Id,
        [Parameter(Mandatory)]
        [string[]]
        #The media URL patterns, * matches anything, e.g https://media.example.com/*
        $Scheme,
        [Parameter(Mandatory)]
        [string]
        #The URL of the oEmbed API
        $Url,
        [Parameter()]
        [switch]
        #The oEmbed API supports discovery
        $Discovery,
        [Parameter()]
        [string]
        #Limits the domain to this HubSpot account
        $PortalId
    )

    process {
        $Body = @{ endpoints = @{ schemes = @($Scheme); url = $Url; discovery = $Discovery.IsPresent } }
        if($PortalId){ $Body.portalId = $PortalId }
        if($PSCmdlet.ShouldProcess("media bridge app $AppId oEmbed domain $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/oembed-domains/$Id" -Method Patch -Body $Body -UseDeveloperApiKey
        }
    }
}
