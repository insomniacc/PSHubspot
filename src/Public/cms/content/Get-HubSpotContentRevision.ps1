function Get-HubSpotContentRevision {
    <#
    .SYNOPSIS
        Retrieves the revisions of a page, blog post, folder or blog
    .DESCRIPTION
        Lists the previous versions of a website page, landing page, blog post, landing page folder or blog's settings, or returns one.
    .OUTPUTS
        PSCustomObject. Revisions with id, updatedAt, user and the content as it was (object).
    .EXAMPLE
        Get-HubSpotContentRevision -Type SitePage -Id 537538297079 -Limit 5
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost', 'Blog')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The item's ID
        $Id,
        [string]
        #The revision's ID, by default all revisions are returned
        $RevisionId,
        [int]
        #The maximum number of revisions to return
        $Limit = 0
    )

    process {
        $Uri = "$($Script:HubSpotContentUri[$Type])/$Id/revisions"
        if($RevisionId){
            Invoke-HubSpotRestMethod -Uri "$Uri/$RevisionId"
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri -Query @{ limit = 25 } -Paginate -Limit $Limit
        }
    }
}
