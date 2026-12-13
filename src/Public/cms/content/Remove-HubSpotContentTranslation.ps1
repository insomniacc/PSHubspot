function Remove-HubSpotContentTranslation {
    <#
    .SYNOPSIS
        Removes content from its language group
    .DESCRIPTION
        Detaches a translation from its language group; the content itself is kept.
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotContentTranslation -Type SitePage -Id 537538298052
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
        #The translation's ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("$Type $Id", 'Remove from its language group')){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/multi-language/detach-from-lang-group" -Method Post -Body @{ id = $Id }
        }
    }
}
