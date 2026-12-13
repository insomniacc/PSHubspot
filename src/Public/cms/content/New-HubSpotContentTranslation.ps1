function New-HubSpotContentTranslation {
    <#
    .SYNOPSIS
        Creates a translation of a page, blog post, author, tag or blog
    .DESCRIPTION
        Creates a copy of CMS content in another language, in the original's language group.
        Some types need more fields in -Properties: a tag its name, an author its blogAuthor details, a blog its slug.
    .OUTPUTS
        PSCustomObject. The translation.
    .EXAMPLE
        New-HubSpotContentTranslation -Type SitePage -Id 537538297079 -Language fr
    .EXAMPLE
        New-HubSpotContentTranslation -Type BlogTag -Id 537536847088 -Language de -Properties @{ name = 'Produkt' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'BlogPost', 'BlogAuthor', 'BlogTag', 'Blog')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The original's ID
        $Id,
        [Parameter(Mandatory)]
        [string]
        #The translation's language, e.g fr or fr-ca
        $Language,
        [string]
        #The original's language, if it has none yet
        $PrimaryLanguage,
        [hashtable]
        #Other fields of the request, e.g @{ name = '...' } for a tag
        $Properties
    )

    process {
        $Body = @{ id = $Id; language = $Language }
        if($PrimaryLanguage){ $Body.primaryLanguage = $PrimaryLanguage }
        if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
        if($PSCmdlet.ShouldProcess("$Type $Id", "Create $Language translation")){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/multi-language/create-language-variation" -Method Post -Body $Body
        }
    }
}
