function Add-HubSpotContentTranslation {
    <#
    .SYNOPSIS
        Adds existing content to another item's language group
    .DESCRIPTION
        Makes a page, blog post, author, tag or blog a translation of another (the primary), in the given language.
    .OUTPUTS
        None.
    .EXAMPLE
        Add-HubSpotContentTranslation -Type SitePage -Id 537538298052 -PrimaryId 537538297079 -Language fr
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
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The translation's ID
        $Id,
        [Parameter(Mandatory)]
        [string]
        #The primary item's ID
        $PrimaryId,
        [Parameter(Mandatory)]
        [string]
        #The translation's language
        $Language,
        [string]
        #The primary item's language, if it has none yet
        $PrimaryLanguage
    )

    $Body = @{ id = $Id; primaryId = $PrimaryId; language = $Language }
    if($PrimaryLanguage){ $Body.primaryLanguage = $PrimaryLanguage }
    if($PSCmdlet.ShouldProcess("$Type $Id", "Add to the language group of $PrimaryId")){
        Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/multi-language/attach-to-lang-group" -Method Post -Body $Body
    }
}
