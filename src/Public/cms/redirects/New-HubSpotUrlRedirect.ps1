function New-HubSpotUrlRedirect {
    <#
    .SYNOPSIS
        Creates a URL redirect
    .DESCRIPTION
        Redirects requests for -RoutePrefix to -Destination. -Properties sets the matching options: isPattern, isMatchFullUrl, isMatchQueryString, isOnlyAfterNotFound, isProtocolAgnostic, isTrailingSlashOptional and precedence.
    .OUTPUTS
        PSCustomObject. The redirect.
    .EXAMPLE
        New-HubSpotUrlRedirect -RoutePrefix '/old-pricing' -Destination '/pricing'
    .EXAMPLE
        New-HubSpotUrlRedirect -RoutePrefix '/blog/:slug' -Destination '/news/:slug' -Properties @{ isPattern = $true }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/create-url-redirect
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The path or URL to redirect
        $RoutePrefix,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #Where requests are redirected to
        $Destination,
        [int]
        #The HTTP status of the redirect, e.g 301 (permanent) or 302 (temporary)
        $RedirectStyle = 301,
        [hashtable]
        #Matching options, e.g @{ isPattern = $true; precedence = 1 }
        $Properties
    )

    $Body = @{ routePrefix = $RoutePrefix; destination = $Destination; redirectStyle = $RedirectStyle }
    if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
    if($PSCmdlet.ShouldProcess($RoutePrefix, "Redirect to $Destination")){
        Invoke-HubSpotRestMethod -Uri 'cms/url-redirects/2026-09' -Method Post -Body $Body
    }
}
