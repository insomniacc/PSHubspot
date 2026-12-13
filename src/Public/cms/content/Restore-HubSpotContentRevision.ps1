function Restore-HubSpotContentRevision {
    <#
    .SYNOPSIS
        Restores a previous version of a page, blog post or folder
    .DESCRIPTION
        Restores a website page, landing page, blog post or landing page folder to a revision (see Get-HubSpotContentRevision). -ToDraft restores it into a page's or post's draft instead.
    .OUTPUTS
        PSCustomObject. The content.
    .EXAMPLE
        Restore-HubSpotContentRevision -Type SitePage -Id 537538297079 -RevisionId 537538298046 -ToDraft
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The item's ID
        $Id,
        [Parameter(Mandatory, Position = 2)]
        [string]
        #The revision's ID
        $RevisionId,
        [switch]
        #Restores into the draft of a page or post
        $ToDraft
    )

    if($PSCmdlet.ShouldProcess("$Type $Id", "Restore revision $RevisionId$(if($ToDraft){ ' to draft' })")){
        Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/$Id/revisions/$RevisionId/restore$(if($ToDraft){ '-to-draft' })" -Method Post
    }
}
