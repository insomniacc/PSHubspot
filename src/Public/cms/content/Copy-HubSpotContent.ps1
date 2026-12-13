function Copy-HubSpotContent {
    <#
    .SYNOPSIS
        Clones a page or blog post
    .DESCRIPTION
        Creates a draft copy of a website page, landing page or blog post.
    .OUTPUTS
        PSCustomObject. The copy.
    .EXAMPLE
        Copy-HubSpotContent -Type SitePage -Id 537538297079 -Name 'Pricing (2027)'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'BlogPost')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The page's or post's ID
        $Id,
        [string]
        #The copy's name
        $Name
    )

    process {
        $Body = @{ id = $Id }
        if($Name){ $Body.cloneName = $Name }
        if($PSCmdlet.ShouldProcess("$Type $Id", 'Clone')){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/clone" -Method Post -Body $Body
        }
    }
}
