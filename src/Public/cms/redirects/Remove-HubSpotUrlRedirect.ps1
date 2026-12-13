function Remove-HubSpotUrlRedirect {
    <#
    .SYNOPSIS
        Deletes a URL redirect
    .DESCRIPTION
        Deletes a URL redirect.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotUrlRedirect | Where-Object routePrefix -like '/campaign-2025*' | Remove-HubSpotUrlRedirect
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/delete-url-redirect
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The redirect's ID
        $RedirectId
    )

    process {
        if($PSCmdlet.ShouldProcess("URL redirect $RedirectId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "cms/url-redirects/2026-09/$RedirectId" -Method Delete
        }
    }
}
