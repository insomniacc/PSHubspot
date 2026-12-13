function Restart-HubSpotPageAbTest {
    <#
    .SYNOPSIS
        Reruns an ended page A/B test
    .DESCRIPTION
        Starts an ended website or landing page A/B test again with its losing variation.
    .OUTPUTS
        None.
    .EXAMPLE
        Restart-HubSpotPageAbTest -Type LandingPage -AbTestId 537526770881 -VariationId 537526770883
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
        #The losing variation's ID
        $VariationId
    )

    process {
        if($PSCmdlet.ShouldProcess("A/B test $AbTestId", 'Rerun')){
            Invoke-HubSpotRestMethod -Uri "$($Script:HubSpotContentUri[$Type])/ab-test/rerun" -Method Post -Body @{ abTestId = $AbTestId; variationId = $VariationId }
        }
    }
}
