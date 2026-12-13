$Script:HubSpotAuth = $null
#? The CMS content types of the *-HubSpotContent commands and their APIs
$Script:HubSpotContentUri = @{
    SitePage          = 'cms/pages/2026-09/site-pages'
    LandingPage       = 'cms/pages/2026-09/landing-pages'
    LandingPageFolder = 'cms/pages/2026-09/landing-pages/folders'
    BlogPost          = 'cms/blogs/2026-09/posts'
    BlogAuthor        = 'cms/blogs/2026-09/authors'
    BlogTag           = 'cms/blogs/2026-09/tags'
    Blog              = 'cms/blog-settings/2026-09/settings'
}

#? Dot sourcing one combined scriptblock is much faster than dot sourcing each file
$Private = Get-ChildItem (Join-Path $PSScriptRoot Private) -Recurse -Filter *.ps1
$Public = Get-ChildItem (Join-Path $PSScriptRoot Public) -Recurse -Filter *.ps1
$Functions = @($Private; $Public).ForEach({
    [System.IO.File]::ReadAllText($_.FullName, [System.Text.Encoding]::UTF8) + [System.Environment]::NewLine
})
. ([System.Management.Automation.ScriptBlock]::Create($Functions))

Export-ModuleMember -Function $Public.BaseName
