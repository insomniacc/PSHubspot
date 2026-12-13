function Search-HubSpotSite {
    <#
    .SYNOPSIS
        Searches the account's website content
    .DESCRIPTION
        Searches the published pages, blog posts, knowledge articles and HubDB-driven pages of the account's sites, like the site search module.
        -Parameters adds other search options, e.g @{ language = 'en'; matchPrefix = $false; boostRecent = '10d' }.
    .OUTPUTS
        PSCustomObject. The matching content.
    .EXAMPLE
        Search-HubSpotSite -Query pricing -Type SITE_PAGE, LANDING_PAGE
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/site-search/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The search term
        $Query,
        [ValidateSet('LANDING_PAGE', 'BLOG_POST', 'SITE_PAGE', 'KNOWLEDGE_ARTICLE', 'LISTING_PAGE', 'STRUCTURED_CONTENT')]
        [string[]]
        #Only returns content of these types
        $Type,
        [string[]]
        #Only returns content on these domains
        $Domain,
        [string[]]
        #Only returns content whose path starts with one of these
        $PathPrefix,
        [hashtable]
        #Other search options
        $Parameters,
        [int]
        #The number of results to return
        $Limit = 10,
        [int]
        #The number of results to skip, for the next page
        $Offset = 0
    )

    $Search = @{ q = $Query; type = $Type; domain = $Domain; pathPrefix = $PathPrefix; limit = $Limit; offset = $Offset }
    if($Parameters){ foreach($Key in $Parameters.Keys){ $Search[$Key] = $Parameters[$Key] } }
    (Invoke-HubSpotRestMethod -Uri 'cms/site-search/2026-09/search' -Query $Search).results
}
