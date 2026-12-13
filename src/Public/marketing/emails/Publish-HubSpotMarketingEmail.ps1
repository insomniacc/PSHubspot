function Publish-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Publishes or sends a marketing email
    .DESCRIPTION
        Publishes a marketing email: a regular email is sent (or scheduled, if it has a publishDate), an automated email goes live.
        Publishing needs Marketing Hub Enterprise or the transactional email add-on.
    .OUTPUTS
        None.
    .EXAMPLE
        Publish-HubSpotMarketingEmail -EmailId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/publish-email
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Publish or send')){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId/publish" -Method Post
        }
    }
}
