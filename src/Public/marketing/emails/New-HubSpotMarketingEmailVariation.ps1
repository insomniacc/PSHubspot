function New-HubSpotMarketingEmailVariation {
    <#
    .SYNOPSIS
        Creates an A/B test variation of a marketing email
    .DESCRIPTION
        Turns a marketing email into an A/B test by adding a variation. Get-HubSpotMarketingEmail -Variation returns it later.
    .OUTPUTS
        PSCustomObject. The variation.
    .EXAMPLE
        New-HubSpotMarketingEmailVariation -EmailId 123 -Name 'Shorter subject'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/create-ab-variation
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId,
        [Parameter(Mandatory)]
        [string]
        #The variation's name
        $Name
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Create A/B variation')){
            Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09/ab-test/create-variation' -Method Post -Body @{ contentId = $EmailId; variationName = $Name }
        }
    }
}
