function Set-HubSpotContentLanguage {
    <#
    .SYNOPSIS
        Changes the languages of a language group, or its primary item
    .DESCRIPTION
        Sets the language of each item in a language group, given as a hashtable of item IDs and languages with the group's -PrimaryId.
        -MakePrimary instead makes the translation -Id the group's primary item.
    .OUTPUTS
        None.
    .EXAMPLE
        Set-HubSpotContentLanguage -Type SitePage -PrimaryId 537538297079 -Languages @{ '537538297079' = 'en-gb'; '537538298052' = 'fr-fr' }
    .EXAMPLE
        Set-HubSpotContentLanguage -Type SitePage -Id 537538298052 -MakePrimary
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Languages')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'BlogPost', 'BlogAuthor', 'BlogTag', 'Blog')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, ParameterSetName = 'Languages')]
        [string]
        #The language group's primary item
        $PrimaryId,
        [Parameter(Mandatory, ParameterSetName = 'Languages')]
        [hashtable]
        #The languages, by item ID
        $Languages,
        [Parameter(Mandatory, ParameterSetName = 'Primary')]
        [string]
        #The translation to make primary
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'Primary')]
        [switch]
        #Makes -Id the language group's primary item
        $MakePrimary
    )

    $Uri = "$($Script:HubSpotContentUri[$Type])/multi-language"
    if($MakePrimary){
        if($PSCmdlet.ShouldProcess("$Type $Id", 'Make primary')){
            Invoke-HubSpotRestMethod -Uri "$Uri/set-new-lang-primary" -Method Put -Body @{ id = $Id }
        }
    }elseif($PSCmdlet.ShouldProcess("$Type language group $PrimaryId", 'Set languages')){
        Invoke-HubSpotRestMethod -Uri "$Uri/update-languages" -Method Post -Body @{ primaryId = $PrimaryId; languages = $Languages }
    }
}
