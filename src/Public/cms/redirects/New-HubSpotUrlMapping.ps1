function New-HubSpotUrlMapping {
    <#
    .SYNOPSIS
        Creates a URL mapping
    .DESCRIPTION
        Creates a URL mapping (a URL redirect, see New-HubSpotUrlRedirect). -Properties sets other fields, e.g isPattern, precedence, note.
    .OUTPUTS
        PSCustomObject. The mapping.
    .EXAMPLE
        New-HubSpotUrlMapping -RoutePrefix '/old-pricing' -Destination '/pricing' -Properties @{ note = 'Pricing page moved' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/create-url-mapping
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
        #Other fields of the mapping
        $Properties
    )

    $Body = @{ routePrefix = $RoutePrefix; destination = $Destination; redirectStyle = $RedirectStyle }
    if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
    if($PSCmdlet.ShouldProcess($RoutePrefix, "Map to $Destination")){
        Invoke-HubSpotRestMethod -Uri 'url-mappings/2026-09/url-mappings' -Method Post -Body $Body
    }
}
