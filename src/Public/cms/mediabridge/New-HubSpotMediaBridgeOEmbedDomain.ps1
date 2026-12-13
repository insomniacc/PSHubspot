function New-HubSpotMediaBridgeOEmbedDomain {
    <#
    .SYNOPSIS
        Adds an oEmbed domain to a media bridge app
    .DESCRIPTION
        Registers the oEmbed API that HubSpot calls for media URLs matching the schemes, so the app's media can be embedded.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The new oEmbed domain, including its id.
    .EXAMPLE
        New-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Scheme 'https://media.example.com/*' -Url 'https://media.example.com/oembed'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/media-bridge/integrator-settings/configure-oembed-domain
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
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
        #Limits the domain to this HubSpot account, by default it applies to all accounts
        $PortalId
    )

    $Body = @{ endpoints = @{ schemes = @($Scheme); url = $Url; discovery = $Discovery.IsPresent } }
    if($PortalId){ $Body.portalId = $PortalId }
    if($PSCmdlet.ShouldProcess("media bridge app $AppId", "Add oEmbed domain $Url")){
        Invoke-HubSpotRestMethod -Uri "media-bridge/2026-09/$AppId/settings/oembed-domains" -Method Post -Body $Body -UseDeveloperApiKey
    }
}
