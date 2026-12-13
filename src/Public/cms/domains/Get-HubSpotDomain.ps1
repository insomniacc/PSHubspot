function Get-HubSpotDomain {
    <#
    .SYNOPSIS
        Retrieves the account's website domains
    .DESCRIPTION
        Lists the domains connected to the account, or returns one by ID.
    .OUTPUTS
        PSCustomObject. Domains with id, domain, isResolving, isUsedForBlogPost, isUsedForSitePage, isPrimaryLandingPage and their other settings.
    .EXAMPLE
        Get-HubSpotDomain | Select-Object domain, isResolving
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/domains/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The domain's ID
        $DomainId,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Returns archived domains
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of domains to return
        $Limit = 0
    )

    process {
        if($DomainId){
            Invoke-HubSpotRestMethod -Uri "cms/domains/2026-09/$DomainId"
        }else{
            Invoke-HubSpotRestMethod -Uri 'cms/domains/2026-09' -Query @{ archived = [bool]$Archived; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
