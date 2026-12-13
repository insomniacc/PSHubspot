function Get-HubSpotContent {
    <#
    .SYNOPSIS
        Retrieves website pages, landing pages, blog posts, authors, tags, folders or blogs
    .DESCRIPTION
        Lists CMS content of one type, or returns items by ID (several are read in one batch call). -Draft returns a page's or post's draft instead.
        -Filter adds HubSpot's property filters, e.g @{ name__icontains = 'pricing'; state = 'PUBLISHED' }. Blog returns the blogs' settings.
    .OUTPUTS
        PSCustomObject. The content, e.g pages with id, name, slug, url, currentState, language, publishDate and their layout.
    .EXAMPLE
        Get-HubSpotContent -Type SitePage -Filter @{ name__icontains = 'pricing' } -Property name, url
    .EXAMPLE
        Get-HubSpotContent -Type BlogPost -Id 123456 -Draft
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/blogs/posts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost', 'BlogAuthor', 'BlogTag', 'Blog')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The items' IDs
        $Id,
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns the draft of a page or post
        $Draft,
        [string[]]
        #The properties to return, by default all
        $Property,
        [switch]
        #Returns archived (deleted) content
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [hashtable]
        #Property filters, e.g @{ name__icontains = 'pricing' }
        $Filter,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Properties to sort by, e.g -updatedAt for descending order
        $Sort,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns content created after this time
        $CreatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns content updated after this time
        $UpdatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of items to return
        $Limit = 0
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
        $Uri = $Script:HubSpotContentUri[$Type]
    }

    process {
        if($Id){ $Id | ForEach-Object { $Ids.Add($_) } }
    }

    end {
        if($Ids.Count -eq 1 -or ($Ids.Count -and ($Draft -or $Type -eq 'Blog'))){
            #? Drafts and blogs can only be read one at a time
            foreach($ItemId in $Ids){
                Invoke-HubSpotRestMethod -Uri "$Uri/$ItemId$(if($Draft){ '/draft' })" -Query @{ property = $Property; archived = [bool]$Archived }
            }
        }elseif($Ids.Count){
            (Invoke-HubSpotRestMethod -Uri "$Uri/batch/read" -Method Post -Query @{ archived = [bool]$Archived } -Body @{ inputs = $Ids.ToArray() }).results
        }else{
            $Query = @{ property = $Property; sort = $Sort; archived = [bool]$Archived; limit = 100 }
            if($CreatedAfter){ $Query.createdAfter = $CreatedAfter.ToUniversalTime().ToString('o') }
            if($UpdatedAfter){ $Query.updatedAfter = $UpdatedAfter.ToUniversalTime().ToString('o') }
            if($Filter){ foreach($Key in $Filter.Keys){ $Query[$Key] = $Filter[$Key] } }
            Invoke-HubSpotRestMethod -Uri $Uri -Query $Query -Paginate -Limit $Limit
        }
    }
}
