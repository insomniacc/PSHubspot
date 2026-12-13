function Get-HubSpotSiteSearchIndex {
    <#
    .SYNOPSIS
        Retrieves what site search indexed for a page
    .DESCRIPTION
        Returns the fields site search indexed for a page, blog post or other content, to check why it is (or isn't) found.
    .OUTPUTS
        PSCustomObject. The content's id, type and indexed fields.
    .EXAMPLE
        Get-HubSpotSiteSearchIndex -ContentId 123456 -Type SITE_PAGE
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/site-search/get-indexed-data
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The content's ID
        $ContentId,
        [ValidateSet('LANDING_PAGE', 'BLOG_POST', 'SITE_PAGE', 'KNOWLEDGE_ARTICLE', 'LISTING_PAGE', 'STRUCTURED_CONTENT')]
        [string]
        #The content's type
        $Type
    )

    process {
        Invoke-HubSpotRestMethod -Uri "cms/site-search/2026-09/indexed-data/$ContentId" -Query @{ type = $Type }
    }
}
