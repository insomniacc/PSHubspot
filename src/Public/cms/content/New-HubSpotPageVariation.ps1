function New-HubSpotPageVariation {
    <#
    .SYNOPSIS
        Starts an A/B test on a page
    .DESCRIPTION
        Creates a variation of a website or landing page, which starts an A/B test between them. End it with Stop-HubSpotPageAbTest.
    .OUTPUTS
        PSCustomObject. The variation, with its abTestId.
    .EXAMPLE
        New-HubSpotPageVariation -Type LandingPage -PageId 537538297081 -Name 'Shorter form'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage')]
        [string]
        #The page type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The page's ID
        $PageId,
        [Parameter(Mandatory)]
        [string]
        #The variation's name
        $Name
    )

    process {
        if($PSCmdlet.ShouldProcess("$Type $PageId", "Create variation $Name")){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/ab-test/create-variation" -Method Post -Body @{ contentId = $PageId; variationName = $Name }
        }
    }
}
