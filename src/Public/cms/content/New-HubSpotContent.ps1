function New-HubSpotContent {
    <#
    .SYNOPSIS
        Creates website pages, landing pages, blog posts, authors, tags or folders
    .DESCRIPTION
        Creates CMS content from its properties, e.g a page's name, slug, templatePath, htmlTitle and layoutSections. Pages and posts are created as drafts: publish them with Publish-HubSpotContent.
        Blog posts need the blog's ID in contentGroupId. Several items can be piped in with -InputObject, they are created in one batch call.
    .OUTPUTS
        PSCustomObject. The content.
    .EXAMPLE
        New-HubSpotContent -Type SitePage -Properties @{ name = 'Pricing'; slug = 'pricing'; templatePath = 'my-theme/templates/page.html' }
    .EXAMPLE
        'Product', 'News' | ForEach-Object { @{ name = $_ } } | New-HubSpotContent -Type BlogTag
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost', 'BlogAuthor', 'BlogTag')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [hashtable]
        #The item's properties
        $Properties,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Several items' properties
        $InputObject
    )

    begin {
        $Items = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){ $InputObject | ForEach-Object { $Items.Add($_) } }else{ $Items.Add($Properties) }
    }

    end {
        if(-not $Items.Count -or -not $PSCmdlet.ShouldProcess("$($Items.Count) $Type items", 'Create')){ return }
        $Uri = $Script:HubSpotContentUri[$Type]
        if($Items.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Body $Items[0]
        }else{
            (Invoke-HubSpotRestMethod -Uri "$Uri/batch/create" -Method Post -Body @{ inputs = $Items.ToArray() }).results
        }
    }
}
