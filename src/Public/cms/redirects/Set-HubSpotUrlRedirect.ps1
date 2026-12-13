function Set-HubSpotUrlRedirect {
    <#
    .SYNOPSIS
        Updates a URL redirect
    .DESCRIPTION
        Changes the given settings of a URL redirect; other settings are kept.
    .OUTPUTS
        PSCustomObject. The redirect.
    .EXAMPLE
        Set-HubSpotUrlRedirect -RedirectId 537540805865 -Destination '/pricing-2027' -RedirectStyle 302
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/update-url-redirect
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The redirect's ID
        $RedirectId,
        [string]
        #The path or URL to redirect
        $RoutePrefix,
        [string]
        #Where requests are redirected to
        $Destination,
        [int]
        #The HTTP status of the redirect, e.g 301 (permanent) or 302 (temporary)
        $RedirectStyle,
        [hashtable]
        #Matching options to change, e.g @{ isPattern = $true; precedence = 1 }
        $Properties
    )

    process {
        $Body = @{}
        if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
        if($RoutePrefix){ $Body.routePrefix = $RoutePrefix }
        if($Destination){ $Body.destination = $Destination }
        if($RedirectStyle){ $Body.redirectStyle = $RedirectStyle }
        if($PSCmdlet.ShouldProcess("URL redirect $RedirectId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "cms/url-redirects/2026-09/$RedirectId" -Method Patch -Body $Body
        }
    }
}
