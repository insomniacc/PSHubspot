function Reset-HubSpotContentDraft {
    <#
    .SYNOPSIS
        Discards a page's or blog post's draft changes
    .DESCRIPTION
        Replaces a website page's, landing page's or blog post's draft with its live version.
    .OUTPUTS
        None.
    .EXAMPLE
        Reset-HubSpotContentDraft -Type LandingPage -Id 537538297081
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'BlogPost')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The page's or post's ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("$Type $Id", 'Discard draft changes')){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/$Id/draft/reset" -Method Post
        }
    }
}
