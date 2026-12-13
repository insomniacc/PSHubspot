function Get-HubSpotUrlRedirect {
    <#
    .SYNOPSIS
        Retrieves URL redirects
    .DESCRIPTION
        Lists the account's URL redirects, or returns one by ID.
    .OUTPUTS
        PSCustomObject. Redirects with id, routePrefix, destination, redirectStyle, precedence and their matching options.
    .EXAMPLE
        Get-HubSpotUrlRedirect | Where-Object routePrefix -like '/old/*'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-redirects/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The redirect's ID
        $RedirectId,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Returns archived redirects
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of redirects to return
        $Limit = 0
    )

    process {
        if($RedirectId){
            Invoke-HubSpotRestMethod -Uri "cms/url-redirects/2026-09/$RedirectId"
        }else{
            Invoke-HubSpotRestMethod -Uri 'cms/url-redirects/2026-09' -Query @{ archived = [bool]$Archived; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
