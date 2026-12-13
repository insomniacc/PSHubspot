function Stop-HubSpotPageAbTest {
    <#
    .SYNOPSIS
        Ends a page's A/B test
    .DESCRIPTION
        Ends a website or landing page A/B test, keeping -WinnerId (the original page or the variation) as the live page.
    .OUTPUTS
        None.
    .EXAMPLE
        Stop-HubSpotPageAbTest -Type LandingPage -AbTestId 537526770881 -WinnerId 537538297081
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
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The A/B test's ID
        $AbTestId,
        [Parameter(Mandatory)]
        [string]
        #The page that won
        $WinnerId
    )

    process {
        if($PSCmdlet.ShouldProcess("A/B test $AbTestId", "End with $WinnerId as the winner")){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/ab-test/end" -Method Post -Body @{ abTestId = $AbTestId; winnerId = $WinnerId }
        }
    }
}
