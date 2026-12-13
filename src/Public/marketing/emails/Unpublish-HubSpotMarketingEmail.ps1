function Unpublish-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Unpublishes or cancels a marketing email
    .DESCRIPTION
        Takes an automated email offline, or cancels a scheduled send.
        Unpublishing needs Marketing Hub Enterprise or the transactional email add-on.
    .OUTPUTS
        None.
    .EXAMPLE
        Unpublish-HubSpotMarketingEmail -EmailId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/unpublish-email
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Unpublish or cancel')){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId/unpublish" -Method Post
        }
    }
}
